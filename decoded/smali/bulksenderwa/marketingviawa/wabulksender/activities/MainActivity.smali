.class public final Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lpub/devrel/easypermissions/EasyPermissions$PermissionCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$MyViewPagerAdapter;,
        Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$OverlayPermissionMessageRunnable;
    }
.end annotation


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public checkWhatsappType:Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public isAccessibilityRestart:Z

.field public isFromSubscription:Z

.field public layouts:[I
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public final permissionResultLauncher:Landroidx/activity/result/ActivityResultLauncher;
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

.field public perms:[Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public redirectIndex:I

.field public sharedPreferenceClass:Lcom/google/SharedPreferenceClass;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public final whatsappSelectionLauncher:Landroidx/activity/result/ActivityResultLauncher;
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


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda3;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda3;-><init>(Landroidx/appcompat/app/AppCompatActivity;I)V

    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->whatsappSelectionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda4;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda4;-><init>(Landroidx/appcompat/app/AppCompatActivity;I)V

    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->permissionResultLauncher:Landroidx/activity/result/ActivityResultLauncher;

    return-void
.end method


# virtual methods
.method public final askAccessibilityPermission()V
    .locals 6

    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d001d

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00e5

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/textview/MaterialTextView;

    if-eqz v3, :cond_0

    const v2, 0x7f0a00e9

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lcom/google/android/material/textview/MaterialTextView;

    if-eqz v4, :cond_0

    const v2, 0x7f0a025f

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    if-eqz v5, :cond_0

    const v2, 0x7f0a02ee

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_0

    const v2, 0x7f0a0343

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_0

    const v2, 0x7f0a0456

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ScrollView;

    if-eqz v5, :cond_0

    const v2, 0x7f0a04f0

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/textview/MaterialTextView;

    if-eqz v5, :cond_0

    const v2, 0x7f0a04f6

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/textview/MaterialTextView;

    if-eqz v5, :cond_0

    const v2, 0x7f0a05a2

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/textview/MaterialTextView;

    if-eqz v5, :cond_0

    const v2, 0x7f0a05a8

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/textview/MaterialTextView;

    if-eqz v5, :cond_0

    const v2, 0x7f0a05d2

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Lcom/google/android/material/textview/MaterialTextView;

    if-eqz v5, :cond_0

    check-cast v1, Landroidx/cardview/widget/CardView;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda1;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;I)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0, p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda2;-><init>(Landroid/app/Dialog;Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void

    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final isAccessibilityServiceNotEnabled()Z
    .locals 4

    const-string v0, "accessibility"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.accessibility.AccessibilityManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/view/accessibility/AccessibilityManager;->getEnabledAccessibilityServiceList(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/accessibilityservice/AccessibilityServiceInfo;

    invoke-virtual {v1}, Landroid/accessibilityservice/AccessibilityServiceInfo;->getResolveInfo()Landroid/content/pm/ResolveInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    iget-object v2, v1, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v1, v1, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 18
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    move-object/from16 v1, p0

    const-string v0, "com.android.vending"

    const-string/jumbo v2, "view"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getId()I

    move-result v2

    const v3, 0x7f0a0165

    const-string v4, "  ::"

    const-string v5, "  not contcat::"

    const-string v6, "MainActivity"

    const/4 v7, 0x0

    if-ne v2, v3, :cond_1

    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->perms:[Ljava/lang/String;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v8, v3

    invoke-static {v3, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-static {v1, v3}, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x5

    iput v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->showPermissionActivity()V

    goto :goto_0

    :cond_0
    new-instance v3, Landroid/content/Intent;

    const-class v8, Lbulksenderwa/marketingviawa/wabulksender/activities/ReportActivity;

    invoke-direct {v3, v1, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v8, "currentItem"

    invoke-virtual {v3, v8, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_1
    :goto_0
    const v3, 0x7f0a0176

    const-string v8, "  not accessibility::"

    if-ne v2, v3, :cond_4

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityServiceNotEnabled()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->askAccessibilityPermission()V

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->perms:[Ljava/lang/String;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v9, v3

    invoke-static {v3, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-static {v1, v3}, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    iput v7, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->showPermissionActivity()V

    goto :goto_1

    :cond_3
    new-instance v3, Landroid/content/Intent;

    const-class v9, Lbulksenderwa/marketingviawa/wabulksender/activities/CampaignListActivity;

    invoke-direct {v3, v1, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_4
    :goto_1
    const v3, 0x7f0a0180

    const/4 v9, 0x1

    if-ne v2, v3, :cond_7

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityServiceNotEnabled()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->askAccessibilityPermission()V

    goto :goto_2

    :cond_5
    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->perms:[Ljava/lang/String;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v10, v3

    invoke-static {v3, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-static {v1, v3}, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    iput v9, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->showPermissionActivity()V

    goto :goto_2

    :cond_6
    new-instance v3, Landroid/content/Intent;

    const-class v10, Lbulksenderwa/marketingviawa/wabulksender/activities/WhatsappToNonContactActivity;

    invoke-direct {v3, v1, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_7
    :goto_2
    const v3, 0x7f0a02bd

    if-ne v2, v3, :cond_8

    new-instance v3, Landroid/content/Intent;

    const-class v10, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;

    invoke-direct {v3, v1, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_8
    const v3, 0x7f0a026f

    const-string v10, "Missing required view with ID: "

    const v11, 0x7f0a0587

    const/4 v12, 0x0

    if-ne v2, v3, :cond_e

    new-instance v3, Landroid/app/Dialog;

    invoke-direct {v3, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v13

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v14, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v14, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v13, v14}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v9}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v13

    const v14, 0x7f0d016f

    invoke-virtual {v13, v14, v12, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v13

    const v14, 0x7f0a00d5

    invoke-static {v14, v13}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v15

    check-cast v15, Landroid/widget/TextView;

    if-eqz v15, :cond_c

    const v14, 0x7f0a00e1

    invoke-static {v14, v13}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v16

    move-object/from16 v14, v16

    check-cast v14, Landroid/widget/TextView;

    if-eqz v14, :cond_b

    const v9, 0x7f0a01a0

    invoke-static {v9, v13}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v17

    if-eqz v17, :cond_a

    const v9, 0x7f0a02e8

    invoke-static {v9, v13}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/LinearLayout;

    if-eqz v17, :cond_a

    invoke-static {v11, v13}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_d

    const v9, 0x7f0a05ae

    invoke-static {v9, v13}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    if-eqz v17, :cond_a

    const v9, 0x7f0a05af

    invoke-static {v9, v13}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v17

    check-cast v17, Landroid/widget/TextView;

    if-eqz v17, :cond_a

    const v9, 0x7f0a05c6

    invoke-static {v9, v13}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v17

    move-object/from16 v9, v17

    check-cast v9, Landroidx/viewpager/widget/ViewPager;

    if-eqz v9, :cond_9

    check-cast v13, Landroidx/cardview/widget/CardView;

    invoke-virtual {v3, v13}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    new-instance v13, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$MyViewPagerAdapter;

    invoke-direct {v13, v1}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$MyViewPagerAdapter;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;)V

    invoke-virtual {v9, v13}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    new-instance v9, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda6;

    const/4 v13, 0x0

    invoke-direct {v9, v3, v13}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda6;-><init>(Landroid/app/Dialog;I)V

    invoke-virtual {v14, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v9, v13, v3, v1}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda7;-><init>(ILandroid/app/Dialog;Landroidx/appcompat/app/AppCompatActivity;)V

    invoke-virtual {v15, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    goto :goto_4

    :cond_9
    const v11, 0x7f0a05c6

    goto :goto_3

    :cond_a
    move v11, v9

    goto :goto_3

    :cond_b
    const v11, 0x7f0a00e1

    goto :goto_3

    :cond_c
    move v11, v14

    :cond_d
    :goto_3
    invoke-virtual {v13}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v11}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/NullPointerException;

    invoke-virtual {v10, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_e
    :goto_4
    const v3, 0x7f0a0239

    if-ne v2, v3, :cond_f

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->showMiPermission()V

    :cond_f
    const v3, 0x7f0a02a0

    if-ne v2, v3, :cond_12

    new-instance v3, Landroid/app/Dialog;

    invoke-direct {v3, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v13, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v13, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v9, v13}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v9

    const v13, 0x7f0d00e2

    invoke-virtual {v9, v13, v12, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v9

    const v12, 0x7f0a02a1

    invoke-static {v12, v9}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/ImageView;

    if-eqz v13, :cond_10

    const v12, 0x7f0a0564

    invoke-static {v12, v9}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    if-eqz v13, :cond_10

    invoke-static {v11, v9}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    if-eqz v12, :cond_11

    const v11, 0x7f0a05ad

    invoke-static {v11, v9}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v12

    check-cast v12, Landroid/widget/TextView;

    if-eqz v12, :cond_11

    check-cast v9, Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v3, v9}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    new-instance v9, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v9, v3, v1}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda5;-><init>(Landroid/app/Dialog;Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;)V

    invoke-virtual {v13, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    goto :goto_5

    :cond_10
    move v11, v12

    :cond_11
    invoke-virtual {v9}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v11}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/NullPointerException;

    invoke-virtual {v10, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_12
    :goto_5
    const v3, 0x7f0a0173

    if-ne v2, v3, :cond_14

    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->perms:[Ljava/lang/String;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v9, v3

    invoke-static {v3, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-static {v1, v3}, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_13

    const/4 v3, 0x2

    iput v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->showPermissionActivity()V

    goto :goto_6

    :cond_13
    new-instance v3, Landroid/content/Intent;

    const-class v9, Lbulksenderwa/marketingviawa/wabulksender/activities/QuickReplyActivity;

    invoke-direct {v3, v1, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_14
    :goto_6
    const v3, 0x7f0a015f

    if-ne v2, v3, :cond_17

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityServiceNotEnabled()Z

    move-result v3

    if-eqz v3, :cond_15

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->askAccessibilityPermission()V

    goto :goto_7

    :cond_15
    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->perms:[Ljava/lang/String;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v9, v3

    invoke-static {v3, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-static {v1, v3}, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_16

    const/4 v3, 0x3

    iput v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->showPermissionActivity()V

    goto :goto_7

    :cond_16
    new-instance v3, Landroid/content/Intent;

    const-class v9, Lbulksenderwa/marketingviawa/wabulksender/groupsender/GroupSelectorActivity;

    invoke-direct {v3, v1, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_17
    :goto_7
    const v3, 0x7f0a048f

    if-ne v2, v3, :cond_18

    new-instance v3, Landroid/content/Intent;

    const-class v9, Lbulksenderwa/marketingviawa/wabulksender/activities/WhatsappTypeSelectionActivity;

    invoke-direct {v3, v1, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v9, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->whatsappSelectionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v9, v3}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :cond_18
    const v3, 0x7f0a017b

    if-ne v2, v3, :cond_1b

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityServiceNotEnabled()Z

    move-result v3

    if-eqz v3, :cond_19

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->askAccessibilityPermission()V

    goto :goto_8

    :cond_19
    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->perms:[Ljava/lang/String;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v9, v3

    invoke-static {v3, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-static {v1, v3}, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1a

    const/4 v3, 0x4

    iput v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->showPermissionActivity()V

    goto :goto_8

    :cond_1a
    new-instance v3, Landroid/content/Intent;

    const-class v9, Lbulksenderwa/marketingviawa/wabulksender/grabChatContacts/GrabChatContactsActivity;

    invoke-direct {v3, v1, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_1b
    :goto_8
    const v3, 0x7f0a0150

    if-ne v2, v3, :cond_1e

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityServiceNotEnabled()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->askAccessibilityPermission()V

    invoke-static {v6, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_9

    :cond_1c
    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->perms:[Ljava/lang/String;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    array-length v8, v3

    invoke-static {v3, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    invoke-static {v1, v3}, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1d

    const/4 v3, 0x6

    iput v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    invoke-static {v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->showPermissionActivity()V

    goto :goto_9

    :cond_1d
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lbulksenderwa/marketingviawa/wabulksender/activities/CampaignStatusActivity;

    invoke-direct {v3, v1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_1e
    :goto_9
    const v3, 0x7f0a015b

    if-ne v2, v3, :cond_1f

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lbulksenderwa/marketingviawa/wabulksender/activities/FAQActivity;

    invoke-direct {v3, v1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_1f
    const v3, 0x7f0a0179

    if-ne v2, v3, :cond_20

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lbulksenderwa/marketingviawa/wabulksender/activities/PremiumSupportActivity;

    invoke-direct {v3, v1, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_20
    const v3, 0x7f0a0174

    if-ne v2, v3, :cond_22

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/4 v4, 0x1

    :try_start_0
    invoke-virtual {v3, v0, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v0, v7}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    const-string v3, "getApplicationInfo(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_a

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move v0, v7

    :goto_a
    if-eqz v0, :cond_21

    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/utils/RateUsUtils;->initRating(Landroid/content/Context;)Linapp/apprating/ratingdialog/RateUsDialog;

    move-result-object v0

    invoke-virtual {v0, v1, v7}, Linapp/apprating/ratingdialog/RateUsDialog;->check(Landroid/content/Context;Z)Z

    goto :goto_b

    :cond_21
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f1202da

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_b

    :catch_1
    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f1202db

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_22
    :goto_b
    const v0, 0x7f0a0160

    if-ne v2, v0, :cond_23

    new-instance v0, Landroid/content/Intent;

    const-class v3, Lbulksenderwa/marketingviawa/wabulksender/activities/HowToUseActivity;

    invoke-direct {v0, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_23
    const v0, 0x7f0a0163

    if-ne v2, v0, :cond_24

    new-instance v0, Landroid/content/Intent;

    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/activities/ManageTemplateActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "isFromSelect"

    invoke-virtual {v0, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "isFromSaved"

    invoke-virtual {v0, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_24
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 53
    .param p1    # Landroid/os/Bundle;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0043

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00b4

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v7, :cond_7

    const v2, 0x7f0a00d7

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Landroid/widget/TextView;

    if-eqz v8, :cond_7

    const v2, 0x7f0a00e2

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_7

    const v2, 0x7f0a0124

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v3, :cond_7

    const v2, 0x7f0a014c

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v10, :cond_7

    const v2, 0x7f0a0150

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v11, :cond_7

    const v2, 0x7f0a0153

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Landroid/widget/LinearLayout;

    if-eqz v12, :cond_7

    const v2, 0x7f0a0158

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a015b

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Landroid/widget/LinearLayout;

    if-eqz v13, :cond_7

    const v2, 0x7f0a015f

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Landroid/widget/LinearLayout;

    if-eqz v14, :cond_7

    const v2, 0x7f0a0160

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Landroid/widget/LinearLayout;

    if-eqz v15, :cond_7

    const v2, 0x7f0a0163

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Landroid/widget/LinearLayout;

    if-eqz v16, :cond_7

    const v2, 0x7f0a0165

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v17, :cond_7

    const v2, 0x7f0a0172

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Landroid/widget/LinearLayout;

    if-eqz v18, :cond_7

    const v2, 0x7f0a0173

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v19, v3

    check-cast v19, Landroid/widget/LinearLayout;

    if-eqz v19, :cond_7

    const v2, 0x7f0a0174

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Landroid/widget/LinearLayout;

    if-eqz v20, :cond_7

    const v2, 0x7f0a0176

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v21, v3

    check-cast v21, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v21, :cond_7

    const v2, 0x7f0a0177

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v22, v3

    check-cast v22, Landroid/widget/LinearLayout;

    if-eqz v22, :cond_7

    const v2, 0x7f0a0179

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, Landroid/widget/LinearLayout;

    if-eqz v23, :cond_7

    const v2, 0x7f0a017b

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Landroid/widget/LinearLayout;

    if-eqz v24, :cond_7

    const v2, 0x7f0a017c

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Landroid/widget/LinearLayout;

    if-eqz v25, :cond_7

    const v2, 0x7f0a017f

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v26, v3

    check-cast v26, Landroid/widget/LinearLayout;

    if-eqz v26, :cond_7

    const v2, 0x7f0a0180

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v27, v3

    check-cast v27, Landroid/widget/LinearLayout;

    if-eqz v27, :cond_7

    const v2, 0x7f0a01a0

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v28

    if-eqz v28, :cond_7

    const v2, 0x7f0a0223

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v29, v3

    check-cast v29, Landroid/widget/FrameLayout;

    if-eqz v29, :cond_7

    const v2, 0x7f0a0239

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v30, v3

    check-cast v30, Landroid/widget/TextView;

    if-eqz v30, :cond_7

    const v2, 0x7f0a026f

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v31, v3

    check-cast v31, Landroid/widget/ImageView;

    if-eqz v31, :cond_7

    const v2, 0x7f0a0276

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v32, v3

    check-cast v32, Landroid/widget/ImageView;

    if-eqz v32, :cond_7

    const v2, 0x7f0a0290

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0291

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0292

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0293

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0294

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0295

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v33, v3

    check-cast v33, Landroid/widget/ImageView;

    if-eqz v33, :cond_7

    const v2, 0x7f0a0296

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v34, v3

    check-cast v34, Landroid/widget/ImageView;

    if-eqz v34, :cond_7

    const v2, 0x7f0a0297

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0298

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v35, v3

    check-cast v35, Landroid/widget/ImageView;

    if-eqz v35, :cond_7

    const v2, 0x7f0a0299

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v36, v3

    check-cast v36, Landroid/widget/ImageView;

    if-eqz v36, :cond_7

    const v2, 0x7f0a029a

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v37, v3

    check-cast v37, Landroid/widget/ImageView;

    if-eqz v37, :cond_7

    const v2, 0x7f0a029b

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v38, v3

    check-cast v38, Landroid/widget/ImageView;

    if-eqz v38, :cond_7

    const v2, 0x7f0a029c

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v39, v3

    check-cast v39, Landroid/widget/ImageView;

    if-eqz v39, :cond_7

    const v2, 0x7f0a02a0

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v40, v3

    check-cast v40, Landroid/widget/ImageView;

    if-eqz v40, :cond_7

    const v2, 0x7f0a02a7

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v41, v3

    check-cast v41, Landroid/widget/ImageView;

    if-eqz v41, :cond_7

    const v2, 0x7f0a02bd

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v42, v3

    check-cast v42, Landroid/widget/ImageView;

    if-eqz v42, :cond_7

    const v2, 0x7f0a02e6

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v43, v3

    check-cast v43, Landroid/widget/LinearLayout;

    if-eqz v43, :cond_7

    const v2, 0x7f0a0350

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v3, :cond_7

    const v2, 0x7f0a031e

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    move-object v2, v1

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    const v3, 0x7f0a0327

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v45, v5

    check-cast v45, Landroid/widget/ImageView;

    if-eqz v45, :cond_6

    const v3, 0x7f0a032f

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_6

    const v3, 0x7f0a0342

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_6

    const v3, 0x7f0a0344

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_6

    const v3, 0x7f0a0345

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_6

    const v3, 0x7f0a035a

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v46, v5

    check-cast v46, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v46, :cond_6

    const v3, 0x7f0a03f3

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v47, v5

    check-cast v47, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v47, :cond_6

    const v3, 0x7f0a048f

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v48, v5

    check-cast v48, Landroid/widget/LinearLayout;

    if-eqz v48, :cond_6

    const v3, 0x7f0a0490

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v49, v5

    check-cast v49, Landroid/widget/TextView;

    if-eqz v49, :cond_6

    const v3, 0x7f0a04f9

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_6

    const v3, 0x7f0a0514

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_6

    const v3, 0x7f0a0519

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_6

    const v3, 0x7f0a051d

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v50, v5

    check-cast v50, Landroid/widget/TextView;

    if-eqz v50, :cond_6

    const v3, 0x7f0a0520

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v51, v5

    check-cast v51, Landroid/widget/TextView;

    if-eqz v51, :cond_6

    const v3, 0x7f0a0552

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v52, v5

    check-cast v52, Landroid/widget/TextView;

    if-eqz v52, :cond_6

    const v3, 0x7f0a056f

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_6

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    move-object v5, v1

    move-object v6, v2

    move-object/from16 v44, v2

    invoke-direct/range {v5 .. v52}, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/airbnb/lottie/LottieAnimationView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Lcom/airbnb/lottie/LottieAnimationView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(Landroid/view/View;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->flNativeBigPlaceholder:Landroid/widget/FrameLayout;

    invoke-static {v0, v1, v0}, Lcom/google/nativetemplates/utils/AdsHelper;->loadNativeAdWithoutCallback(Landroid/content/Context;Landroid/widget/FrameLayout;Landroidx/lifecycle/LifecycleOwner;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    const/4 v3, 0x4

    const-string v5, "android.permission.READ_EXTERNAL_STORAGE"

    const/4 v6, 0x3

    const-string v7, "android.permission.WRITE_CONTACTS"

    const/4 v8, 0x2

    const-string v9, "android.permission.READ_CONTACTS"

    const/4 v10, 0x1

    if-lt v1, v2, :cond_1

    const/16 v2, 0x21

    if-ne v1, v2, :cond_0

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "android.permission.POST_NOTIFICATIONS"

    aput-object v2, v1, v4

    aput-object v9, v1, v10

    aput-object v7, v1, v8

    const-string v2, "android.permission.READ_MEDIA_AUDIO"

    aput-object v2, v1, v6

    const-string v2, "android.permission.READ_MEDIA_IMAGES"

    aput-object v2, v1, v3

    const/4 v2, 0x5

    const-string v3, "android.permission.READ_MEDIA_VIDEO"

    aput-object v3, v1, v2

    goto :goto_0

    :cond_0
    new-array v1, v6, [Ljava/lang/String;

    aput-object v9, v1, v4

    aput-object v7, v1, v10

    aput-object v5, v1, v8

    goto :goto_0

    :cond_1
    const/16 v2, 0x1d

    if-lt v1, v2, :cond_2

    new-array v1, v6, [Ljava/lang/String;

    aput-object v5, v1, v4

    aput-object v9, v1, v10

    aput-object v7, v1, v8

    goto :goto_0

    :cond_2
    new-array v1, v3, [Ljava/lang/String;

    aput-object v5, v1, v4

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v1, v10

    aput-object v9, v1, v8

    aput-object v7, v1, v6

    :goto_0
    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->perms:[Ljava/lang/String;

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->txtMarq:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setSelected(Z)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->txtCampSta:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setSelected(Z)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->spWhatsappType:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setSelected(Z)V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;

    invoke-direct {v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;-><init>(Landroid/app/Activity;)V

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->checkWhatsappType:Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda0;-><init>(Landroidx/appcompat/app/AppCompatActivity;)V

    iput-object v2, v1, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;->onWhatsappTypeSelect:Lbulksenderwa/marketingviawa/wabulksender/interfaces/OnWhatsappTypeSelect;

    new-instance v1, Lcom/google/SharedPreferenceClass;

    invoke-direct {v1, v0}, Lcom/google/SharedPreferenceClass;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->spWhatsappType:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setSelected(Z)V

    const-string v1, "isDialogShows"

    invoke-static {v1, v4}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->whatsappSelectionLauncher:Landroidx/activity/result/ActivityResultLauncher;

    const-class v3, Lbulksenderwa/marketingviawa/wabulksender/activities/WhatsappTypeSelectionActivity;

    const-string v5, "MainActivity"

    if-nez v1, :cond_3

    const-string v1, "  isDialogShows"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/google/SharedPreferenceClass;->getWhatsappType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    :try_start_0
    invoke-virtual {v6, v1, v10}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string v1, "  watsapp luncher"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v1}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :goto_1
    const-string v1, "isAppStarted"

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v1, v4}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/utils/CheckInternetConnectionUtils;->isNetworkConnected2(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/google/SharedPreferenceClass;->isPremiumEnable()Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/activities/SubscriptionPlanActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "isFromSetting"

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_4
    const v1, 0x7f0d001f

    const v2, 0x7f0d0020

    filled-new-array {v1, v2}, [I

    move-result-object v1

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->layouts:[I

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string/jumbo v2, "xiaomi"

    invoke-static {v1, v2, v10}, Lkotlin/text/StringsKt__StringsJVMKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->permissionInfoCard:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :cond_5
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->permissionInfoCard:Lcom/google/android/material/card/MaterialCardView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_2
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda8;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->btnReEnable:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0, v3}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda9;-><init>(Landroidx/appcompat/app/AppCompatActivity;I)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llPremium:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, v0, v3}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda10;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvPersonalize:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda0;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3}, Lcom/google/android/material/textfield/ClearTextEndIconDelegate$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvStatusSaver:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda12;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda12;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvUnsubscribe:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, v0, v3}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda13;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvWCallBlock:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda14;

    invoke-direct {v2, v0, v3}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda14;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvChatReport:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, v0, v3}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda15;-><init>(Ljava/lang/Object;I)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvBackup:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvMessageReport:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvSendMessage:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvWaToNonContact:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivSetting:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivAccess:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->goToSetting:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivInfo:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->spWTView:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvQuickReply:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvGroupSender:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvUnsavedContactGraber:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvCampStatus:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvFAQ:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvHowToUse:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvSupport:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvRate:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->cvManageTemplate:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {p0 .. p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v1

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$onBackPressedTrigger$1;

    invoke-direct {v2, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$onBackPressedTrigger$1;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;)V

    invoke-virtual {v1, v0, v2}, Landroidx/activity/OnBackPressedDispatcher;->addCallback(Landroidx/lifecycle/LifecycleOwner;Landroidx/activity/OnBackPressedCallback;)V

    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;->wire(Landroid/app/Activity;)V

    return-void

    :cond_6
    move v2, v3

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

.method public final onPermissionsDenied(Ljava/util/List;)V
    .locals 8
    .param p1    # Ljava/util/List;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "perms"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Lpub/devrel/easypermissions/helper/PermissionHelper;->newInstance(Landroid/app/Activity;)Lpub/devrel/easypermissions/helper/PermissionHelper;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lpub/devrel/easypermissions/helper/PermissionHelper;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_0

    const/4 p1, 0x0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f1202f5

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_0

    :cond_1
    move-object v3, p1

    :goto_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, 0x7f12038f

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_1

    :cond_2
    move-object v4, p1

    :goto_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x104000a

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    goto :goto_2

    :cond_3
    move-object v5, p1

    :goto_2
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/high16 v0, 0x1040000

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    goto :goto_3

    :cond_4
    move-object v6, p1

    :goto_3
    new-instance v0, Lpub/devrel/easypermissions/AppSettingsDialog;

    const/16 v7, 0x3ebd

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lpub/devrel/easypermissions/AppSettingsDialog;-><init>(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v1, v0, Lpub/devrel/easypermissions/AppSettingsDialog;->mContext:Landroid/content/Context;

    new-instance v2, Landroid/content/Intent;

    const-class v3, Lpub/devrel/easypermissions/AppSettingsDialogHolderActivity;

    invoke-direct {v2, v1, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "extra_app_settings"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object v1, v0, Lpub/devrel/easypermissions/AppSettingsDialog;->mActivityOrFragment:Ljava/lang/Object;

    instance-of v3, v1, Landroid/app/Activity;

    iget v0, v0, Lpub/devrel/easypermissions/AppSettingsDialog;->mRequestCode:I

    if-eqz v3, :cond_5

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_4

    :cond_5
    instance-of v3, v1, Landroidx/fragment/app/Fragment;

    if-eqz v3, :cond_6

    check-cast v1, Landroidx/fragment/app/Fragment;

    invoke-virtual {v1, v2, v0, p1}, Landroidx/fragment/app/Fragment;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V

    :cond_6
    :goto_4
    return-void
.end method

.method public final onPermissionsGranted(Ljava/util/ArrayList;)V
    .locals 1
    .param p1    # Ljava/util/ArrayList;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string p1, "MainActivity"

    const-string v0, "  onPermissionsGranted::"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 16
    .param p2    # [Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p3    # [I
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "permissions"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "grantResults"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super/range {p0 .. p3}, Landroidx/fragment/app/FragmentActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    array-length v4, v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    move v4, v6

    :goto_0
    xor-int/2addr v4, v5

    if-eqz v4, :cond_5

    filled-new-array/range {p0 .. p0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lpub/devrel/easypermissions/EasyPermissions;->onRequestPermissionsResult(I[Ljava/lang/String;[I[Ljava/lang/Object;)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const-class v4, Lbulksenderwa/marketingviawa/wabulksender/activities/CampaignListActivity;

    const-class v7, Lbulksenderwa/marketingviawa/wabulksender/activities/WhatsappToNonContactActivity;

    const-class v8, Lbulksenderwa/marketingviawa/wabulksender/activities/QuickReplyActivity;

    const-class v9, Lbulksenderwa/marketingviawa/wabulksender/groupsender/GroupSelectorActivity;

    const-class v10, Lbulksenderwa/marketingviawa/wabulksender/grabChatContacts/GrabChatContactsActivity;

    const-string v11, "currentItem"

    const-class v12, Lbulksenderwa/marketingviawa/wabulksender/activities/ReportActivity;

    const-class v13, Lbulksenderwa/marketingviawa/wabulksender/activities/CampaignStatusActivity;

    const-class v14, Lbulksenderwa/marketingviawa/wabulksender/personlizeMessage/ui/PersonalizeCampaignList;

    const/16 v15, 0x1e

    if-eq v2, v15, :cond_3

    const/16 v5, 0x1f

    if-eq v2, v5, :cond_3

    const/16 v5, 0x20

    if-ne v2, v5, :cond_1

    goto/16 :goto_2

    :cond_1
    if-ne v1, v15, :cond_5

    :try_start_0
    aget v1, v3, v6

    if-nez v1, :cond_5

    const/4 v1, 0x1

    aget v1, v3, v1

    if-nez v1, :cond_5

    const/4 v1, 0x2

    aget v1, v3, v1

    if-nez v1, :cond_5

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityServiceNotEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->askAccessibilityPermission()V

    goto/16 :goto_4

    :cond_2
    iget v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v14}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :pswitch_1
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v13}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :pswitch_2
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v12}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v11, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :pswitch_3
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :pswitch_4
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :pswitch_5
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :pswitch_6
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :pswitch_7
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_1
    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    goto/16 :goto_4

    :cond_3
    :goto_2
    if-ne v1, v15, :cond_5

    aget v1, v3, v6

    if-nez v1, :cond_5

    const/4 v1, 0x1

    aget v1, v3, v1

    if-nez v1, :cond_5

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityServiceNotEnabled()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->askAccessibilityPermission()V

    goto :goto_4

    :cond_4
    iget v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->redirectIndex:I

    packed-switch v1, :pswitch_data_1

    goto :goto_3

    :pswitch_8
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v14}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :pswitch_9
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v13}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :pswitch_a
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v12}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v11, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :pswitch_b
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :pswitch_c
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :pswitch_d
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :pswitch_e
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    :pswitch_f
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_3
    invoke-static/range {p0 .. p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_5
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method

.method public final onResume()V
    .locals 7

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->checkWhatsappType:Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;->getCurrentWhatsAppType()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->spWhatsappType:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/google/SharedPreferenceClass;->isPremiumEnable()Z

    move-result v0

    const/4 v1, -0x1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isFromSubscription:Z

    if-eqz v0, :cond_0

    const/4 v3, 0x1

    iput-boolean v3, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isFromSubscription:Z

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->flNativeBigPlaceholder:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llPremium:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->lvYourPro:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon35:Landroid/widget/ImageView;

    const v4, 0x7f08037f

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon34:Landroid/widget/ImageView;

    const v4, 0x7f080370

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon38:Landroid/widget/ImageView;

    const v4, 0x7f0804a4

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon39:Landroid/widget/ImageView;

    const v4, 0x7f080509

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon40:Landroid/widget/ImageView;

    const v4, 0x7f0804e7

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon41:Landroid/widget/ImageView;

    const v4, 0x7f0800c9

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon42:Landroid/widget/ImageView;

    const v4, 0x7f08050e

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->btnStart:Landroid/widget/TextView;

    const v4, 0x7f0804af

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v4, "#EEEDE1"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llAccRestart:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->btnStart:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llParent:Landroidx/constraintlayout/widget/ConstraintLayout;

    const v1, 0x7f0804b0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->backupPro:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-static {p0}, Lcom/google/android/gms/auth/api/signin/GoogleSignIn;->getLastSignedInAccount(Landroid/content/Context;)Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivBackup:Landroid/widget/ImageView;

    const v1, 0x7f0804f5

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f12037e

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->txtBackupText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    :cond_1
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llPremium:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->lvYourPro:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v4, "#F1F3F4"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llAccRestart:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon35:Landroid/widget/ImageView;

    const v4, 0x7f08037c

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon34:Landroid/widget/ImageView;

    const v4, 0x7f08036f

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon39:Landroid/widget/ImageView;

    const v4, 0x7f08050a

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon40:Landroid/widget/ImageView;

    const v4, 0x7f0804e8

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon41:Landroid/widget/ImageView;

    const v4, 0x7f0800c8

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivIcon42:Landroid/widget/ImageView;

    const v4, 0x7f080513

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->btnStart:Landroid/widget/TextView;

    const v4, 0x7f080512

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llParent:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->backupPro:Lcom/airbnb/lottie/LottieAnimationView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const v1, 0x7f060370

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat$Api23Impl;->getColor(Landroid/content/Context;I)I

    move-result v1

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->btnStart:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f120365

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->txtBackupText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivBackup:Landroid/widget/ImageView;

    const v1, 0x7f080496

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_2
    :goto_0
    iget-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityRestart:Z

    const-string v1, "SendMessageScreen"

    const-string v4, " service class::"

    if-eqz v0, :cond_5

    iput-boolean v3, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->isAccessibilityRestart:Z

    sget-object v0, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->instance:Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;

    invoke-static {v4, v0, v1}, Lorg/apache/poi/hssf/dev/BiffDrawingToXml$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;Ljava/lang/String;)V

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    move v0, v3

    :goto_1
    const-string v5, "SenderMessageService"

    if-eqz v0, :cond_4

    const-string v0, "  :: service is responsive"

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartedDialog;

    new-instance v5, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$onResume$accessibilityRestartedDialog$1;

    invoke-direct {v5, p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$onResume$accessibilityRestartedDialog$1;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;)V

    const v6, 0x7f1202b0

    invoke-direct {v0, p0, v6, v5}, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartedDialog;-><init>(Landroid/content/Context;ILbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartedDialog$PositiveButtonListener;)V

    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartedDialog;->show()V

    goto :goto_2

    :cond_4
    const-string v0, "  :: service is not responsive"

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    sget-object v0, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->instance:Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;

    invoke-static {v4, v0, v1}, Lorg/apache/poi/hssf/dev/BiffDrawingToXml$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;Ljava/lang/String;)V

    if-eqz v0, :cond_6

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llAccRestart:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    :cond_6
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->llAccRestart:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    const-string v0, "iPersonalizeShowed"

    invoke-static {v0, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivNew:Landroid/widget/ImageView;

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_4

    :cond_7
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityMainBinding;->ivNew:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_4
    return-void
.end method

.method public final showMiPermission()V
    .locals 5

    const-string v0, "extra_pkgname"

    const-string v1, "com.miui.securitycenter"

    const-string v2, "miui.intent.action.APP_PERM_EDITOR"

    :try_start_0
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v4, "com.miui.permcenter.permissions.PermissionsEditorActivity"

    invoke-virtual {v3, v1, v4}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.miui.permcenter.permissions.AppPermissionsEditorActivity"

    invoke-virtual {v3, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method

.method public final showPermissionActivity()V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lbulksenderwa/marketingviawa/wabulksender/activities/PermissionScreenActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;->permissionResultLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method
