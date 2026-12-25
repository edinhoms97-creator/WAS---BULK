.class public final Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$OnViewClicked;
    }
.end annotation


# instance fields
.field public addWindowManager:Landroid/view/WindowManager;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public context:Landroid/content/Context;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public displayMetrics:Landroid/util/DisplayMetrics;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public initialTouchX:F

.field public initialTouchY:F

.field public initialX:I

.field public initialY:I

.field public onViewClicked:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$OnViewClicked;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public progressView:Landroidx/constraintlayout/widget/ConstraintLayout;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public transparentOverlay:Landroid/widget/ImageView;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field


# virtual methods
.method public final addExpandProgressView()V
    .locals 32
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    # WAS Bulk Mod: se "ocultar overlay" estiver ligado (padrao), nao mostra o menu flutuante.
    move-object/from16 v0, p0

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->context:Landroid/content/Context;

    invoke-static {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->shouldHideOverlay(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :mod_show_overlay_a

    return-void
    :mod_show_overlay_a

    move-object/from16 v0, p0

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->context:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0142

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00a4

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/airbnb/lottie/LottieAnimationView;

    if-eqz v3, :cond_3

    const v2, 0x7f0a00ba

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v7, :cond_3

    const v2, 0x7f0a00e1

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Landroid/widget/LinearLayout;

    if-eqz v8, :cond_3

    const v2, 0x7f0a00f9

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroid/widget/TextView;

    if-eqz v9, :cond_3

    const v2, 0x7f0a011d

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    if-eqz v3, :cond_3

    move-object v2, v1

    check-cast v2, Landroidx/constraintlayout/widget/ConstraintLayout;

    const v3, 0x7f0a027f

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Landroid/widget/ImageView;

    if-eqz v10, :cond_2

    const v3, 0x7f0a0280

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Landroid/widget/ImageView;

    if-eqz v11, :cond_2

    const v3, 0x7f0a02a5

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object v12, v5

    check-cast v12, Landroid/widget/ImageView;

    if-eqz v12, :cond_2

    const v3, 0x7f0a02a6

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object v13, v5

    check-cast v13, Landroid/widget/ImageView;

    if-eqz v13, :cond_2

    const v3, 0x7f0a0317

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_2

    const v3, 0x7f0a03fc

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object v14, v5

    check-cast v14, Landroid/widget/LinearLayout;

    if-eqz v14, :cond_2

    const v3, 0x7f0a0408

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object v15, v5

    check-cast v15, Landroid/widget/ProgressBar;

    if-eqz v15, :cond_2

    const v3, 0x7f0a0409

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v16, v5

    check-cast v16, Landroid/widget/ProgressBar;

    if-eqz v16, :cond_2

    const v3, 0x7f0a040a

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v17, v5

    check-cast v17, Landroid/widget/TextView;

    if-eqz v17, :cond_2

    const v3, 0x7f0a040b

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v18, v5

    check-cast v18, Landroid/widget/TextView;

    if-eqz v18, :cond_2

    const v3, 0x7f0a0484

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v19, v5

    check-cast v19, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v19, :cond_2

    const v3, 0x7f0a04a7

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v20, v5

    check-cast v20, Landroid/widget/LinearLayout;

    if-eqz v20, :cond_2

    const v3, 0x7f0a0528

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v21, v5

    check-cast v21, Landroid/widget/TextView;

    if-eqz v21, :cond_2

    const v3, 0x7f0a0566

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v22, v5

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_2

    const v3, 0x7f0a057f

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    if-eqz v5, :cond_2

    const v3, 0x7f0a0581

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v23, v5

    check-cast v23, Landroid/widget/TextView;

    if-eqz v23, :cond_2

    const v3, 0x7f0a05ac

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v24, v5

    check-cast v24, Landroid/widget/TextView;

    if-eqz v24, :cond_2

    const v3, 0x7f0a05d0

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v5, :cond_2

    const v3, 0x7f0a05d7

    invoke-static {v3, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v5

    move-object/from16 v25, v5

    check-cast v25, Landroid/widget/ImageView;

    if-eqz v25, :cond_2

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    move-object v5, v1

    move-object v6, v2

    invoke-direct/range {v5 .. v25}, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/ProgressBar;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    iput-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->progressView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v28, -0x2

    const/16 v29, 0x7f0

    const/16 v27, -0x2

    const/16 v30, 0x8

    const/16 v31, -0x3

    move-object/from16 v26, v1

    invoke-direct/range {v26 .. v31}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v2, 0x31

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lcom/google/android/material/datepicker/MaterialDatePicker$$ExternalSyntheticLambda0;

    const/4 v4, 0x5

    invoke-direct {v3, v0, v4}, Lcom/google/android/material/datepicker/MaterialDatePicker$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;I)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->ivCollapse:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda2;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Object;I)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->ivCollapse2:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda3;-><init>(Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;Landroid/view/WindowManager$LayoutParams;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->ivMove:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda4;

    invoke-direct {v3, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda4;-><init>(Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;Landroid/view/WindowManager$LayoutParams;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->ivMove2:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->addWindowManager:Landroid/view/WindowManager;

    if-eqz v2, :cond_0

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda5;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;I)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->playPauseTv:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda6;-><init>(Ljava/lang/Object;I)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->stopTv:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Object;I)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->btnSkip:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->addWindowManager:Landroid/view/WindowManager;

    if-eqz v2, :cond_1

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->progressView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-interface {v2, v3, v1}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->progressView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_2
    move v2, v3

    :cond_3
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

.method public final addTransparentOverlay()V
    .locals 10

    # WAS Bulk Mod: se "ocultar overlay" estiver ligado (padrao), nao mostra a cortina flutuante.
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->context:Landroid/content/Context;
    invoke-static {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->shouldHideOverlay(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :mod_show_overlay_b
    return-void
    :mod_show_overlay_b

    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->transparentOverlay:Landroid/widget/ImageView;

    const-string v2, "#99000000"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v0, Landroid/graphics/Point;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2}, Landroid/graphics/Point;-><init>(II)V

    iget-object v3, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->addWindowManager:Landroid/view/WindowManager;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget v5, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v3, "navigation_bar_height"

    const-string v4, "dimen"

    const-string v6, "android"

    invoke-virtual {v1, v3, v4, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    const-string v7, "status_bar_height"

    invoke-virtual {v1, v7, v4, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-lez v3, :cond_0

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v2, v1

    :cond_0
    add-int v6, v0, v2

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v8, 0x788

    const/4 v9, -0x3

    const/16 v7, 0x7f0

    move-object v4, v0

    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const/16 v1, 0x11

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->addWindowManager:Landroid/view/WindowManager;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->transparentOverlay:Landroid/widget/ImageView;

    invoke-interface {v1, v2, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->transparentOverlay:Landroid/widget/ImageView;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->transparentOverlay:Landroid/widget/ImageView;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda0;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public final getDialogBinding()Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    return-object v0
.end method

.method public final initializeWindowManager()V
    .locals 2

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->context:Landroid/content/Context;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string/jumbo v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.WindowManager"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->addWindowManager:Landroid/view/WindowManager;

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->displayMetrics:Landroid/util/DisplayMetrics;

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->addWindowManager:Landroid/view/WindowManager;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->displayMetrics:Landroid/util/DisplayMetrics;

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    return-void
.end method

.method public final invalidButtons()V
    .locals 4

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->context:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f120372

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->txtStop:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f1202c6

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->txtPause:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->txtStop:Landroid/widget/TextView;

    const-string v1, "STOP"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->txtPause:Landroid/widget/TextView;

    const-string v1, "PAUSE"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public final setCurrentCampaignText(Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressReportTV:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressReportTV2:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressReportTV:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressReportTV2:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public final setMaxProgress(I)V
    .locals 1

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setMax(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressBar2:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setMax(I)V

    return-void
.end method

.method public final setMessageSendingDelayProgress(I)V
    .locals 1

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressBar2:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->progressBar2:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_0
    return-void
.end method

.method public final setVisibilityProgressView(I)V
    .locals 1

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->progressView:Landroidx/constraintlayout/widget/ConstraintLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public final setVisibilityTransparentOverlay(I)V
    .locals 1

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->transparentOverlay:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public final updateContactDetails(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "contactName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contactNumber"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->txtcontactName:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->dialogBinding:Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p1, p1, Lbulksenderwa/marketingviawa/wabulksender/databinding/PauseViewBinding;->txtContactNumber:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
