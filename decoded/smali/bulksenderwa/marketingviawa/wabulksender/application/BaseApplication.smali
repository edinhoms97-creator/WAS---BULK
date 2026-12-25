.class public Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication;
.super Lcom/google/nativetemplates/utils/BaseApplication;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication$MyCustomEventListener;,
        Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication$MyCustomCrashDataCollector;
    }
.end annotation


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public sharedPreferenceClass:Lcom/google/SharedPreferenceClass;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "org.apache.poi.javax.xml.stream.XMLInputFactory"

    const-string v1, "com.fasterxml.aalto.stax.InputFactoryImpl"

    invoke-static {v0, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "org.apache.poi.javax.xml.stream.XMLOutputFactory"

    const-string v1, "com.fasterxml.aalto.stax.OutputFactoryImpl"

    invoke-static {v0, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "org.apache.poi.javax.xml.stream.XMLEventFactory"

    const-string v1, "com.fasterxml.aalto.stax.EventFactoryImpl"

    invoke-static {v0, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/google/nativetemplates/utils/BaseApplication;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "activity"
        }
    .end annotation

    const-string p1, "BaseApplication"

    const-string v0, " is destroyed"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/google/SharedPreferenceClass;->editIsFirstTime(Z)V

    return-void
.end method

.method public onCreate()V
    .locals 8
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    const-string v0, "com.fasterxml.aalto.stax.EventFactoryImpl"

    const-string v1, "com.fasterxml.aalto.stax.OutputFactoryImpl"

    const-string v2, "com.fasterxml.aalto.stax.InputFactoryImpl"

    invoke-super {p0}, Lcom/google/nativetemplates/utils/BaseApplication;->onCreate()V

    # WAS Bulk Mod: aplica modo escuro persistido (antes de inflar qualquer UI)
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isDarkMode(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :mod_dark_skip

    const/4 v3, 0x2

    invoke-static {v3}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V

    :mod_dark_skip
    const-string v3, "MyApp"

    const-string v4, " is in onCreate()"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string/jumbo v3, "uuu"

    const-string v4, "onCreate:application"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    new-instance v3, Lcom/google/SharedPreferenceClass;

    invoke-direct {v3, p0}, Lcom/google/SharedPreferenceClass;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-virtual {p0, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    iget-object v3, p0, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-virtual {v3}, Lcom/google/SharedPreferenceClass;->isPremiumEnable()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication$$ExternalSyntheticLambda0;-><init>(Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication;)V

    invoke-static {p0, v3}, Lcom/google/android/gms/ads/MobileAds;->initialize(Landroid/content/Context;Lcom/google/android/gms/ads/initialization/OnInitializationCompleteListener;)V

    sget-object v3, Landroidx/lifecycle/ProcessLifecycleOwner;->newInstance:Landroidx/lifecycle/ProcessLifecycleOwner;

    iget-object v3, v3, Landroidx/lifecycle/ProcessLifecycleOwner;->registry:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {v3, p0}, Landroidx/lifecycle/LifecycleRegistry;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    :cond_0
    new-instance v3, Lcom/yariksoffice/lingver/store/PreferenceLocaleStore;

    new-instance v4, Ljava/util/Locale;

    const-string v5, "en"

    invoke-direct {v4, v5}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, p0, v4}, Lcom/yariksoffice/lingver/store/PreferenceLocaleStore;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    sget-object v4, Lcom/yariksoffice/lingver/Lingver;->Companion:Lcom/yariksoffice/lingver/Lingver$Companion;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lcom/yariksoffice/lingver/Lingver;->instance:Lcom/yariksoffice/lingver/Lingver;

    if-nez v4, :cond_7

    new-instance v4, Lcom/yariksoffice/lingver/Lingver;

    new-instance v5, Lcom/yariksoffice/lingver/UpdateLocaleDelegate;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-direct {v4, v3, v5}, Lcom/yariksoffice/lingver/Lingver;-><init>(Lcom/yariksoffice/lingver/store/PreferenceLocaleStore;Lcom/yariksoffice/lingver/UpdateLocaleDelegate;)V

    new-instance v5, Lcom/yariksoffice/lingver/LingverActivityLifecycleCallbacks;

    new-instance v6, Lcom/yariksoffice/lingver/Lingver$initialize$1;

    invoke-direct {v6, v4}, Lcom/yariksoffice/lingver/Lingver$initialize$1;-><init>(Lcom/yariksoffice/lingver/Lingver;)V

    invoke-direct {v5, v6}, Lcom/yariksoffice/lingver/LingverActivityLifecycleCallbacks;-><init>(Lcom/yariksoffice/lingver/Lingver$initialize$1;)V

    invoke-virtual {p0, v5}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    new-instance v5, Lcom/yariksoffice/lingver/LingverApplicationCallbacks;

    new-instance v6, Lcom/yariksoffice/lingver/Lingver$initialize$2;

    invoke-direct {v6, v4, p0}, Lcom/yariksoffice/lingver/Lingver$initialize$2;-><init>(Lcom/yariksoffice/lingver/Lingver;Landroid/app/Application;)V

    invoke-direct {v5, v6}, Lcom/yariksoffice/lingver/LingverApplicationCallbacks;-><init>(Lcom/yariksoffice/lingver/Lingver$initialize$2;)V

    invoke-virtual {p0, v5}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    const-string v5, "follow_system_locale_key"

    iget-object v6, v3, Lcom/yariksoffice/lingver/store/PreferenceLocaleStore;->prefs:Landroid/content/SharedPreferences;

    const/4 v7, 0x0

    invoke-interface {v6, v5, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v3, v4, Lcom/yariksoffice/lingver/Lingver;->systemLocale:Ljava/util/Locale;

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Lcom/yariksoffice/lingver/store/PreferenceLocaleStore;->getLocale()Ljava/util/Locale;

    move-result-object v3

    :goto_0
    invoke-virtual {v4, p0, v3}, Lcom/yariksoffice/lingver/Lingver;->persistAndApply(Landroid/content/Context;Ljava/util/Locale;)V

    sput-object v4, Lcom/yariksoffice/lingver/Lingver;->instance:Lcom/yariksoffice/lingver/Lingver;

    sget-object v3, Lcat/ereza/customactivityoncrash/CustomActivityOnCrash;->config:Lcat/ereza/customactivityoncrash/config/CaocConfig;

    new-instance v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;

    invoke-direct {v4}, Lcat/ereza/customactivityoncrash/config/CaocConfig;-><init>()V

    iget v5, v3, Lcat/ereza/customactivityoncrash/config/CaocConfig;->backgroundMode:I

    iget-object v5, v3, Lcat/ereza/customactivityoncrash/config/CaocConfig;->errorDrawable:Ljava/lang/Integer;

    iput-object v5, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->errorDrawable:Ljava/lang/Integer;

    iget-object v5, v3, Lcat/ereza/customactivityoncrash/config/CaocConfig;->errorActivityClass:Ljava/lang/Class;

    iput-object v5, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->errorActivityClass:Ljava/lang/Class;

    iget-object v5, v3, Lcat/ereza/customactivityoncrash/config/CaocConfig;->customCrashDataCollector:Lcat/ereza/customactivityoncrash/CustomActivityOnCrash$CustomCrashDataCollector;

    iput-object v5, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->customCrashDataCollector:Lcat/ereza/customactivityoncrash/CustomActivityOnCrash$CustomCrashDataCollector;

    iget-object v5, v3, Lcat/ereza/customactivityoncrash/config/CaocConfig;->restartActivityClass:Ljava/lang/Class;

    iput-object v5, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->restartActivityClass:Ljava/lang/Class;

    iget-object v3, v3, Lcat/ereza/customactivityoncrash/config/CaocConfig;->eventListener:Lcat/ereza/customactivityoncrash/CustomActivityOnCrash$EventListener;

    iput-object v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->eventListener:Lcat/ereza/customactivityoncrash/CustomActivityOnCrash$EventListener;

    iput v7, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->backgroundMode:I

    const/4 v3, 0x1

    iput-boolean v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->enabled:Z

    iput-boolean v7, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->showErrorDetails:Z

    iput-boolean v7, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->showRestartButton:Z

    iput-boolean v7, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->logErrorOnRestart:Z

    iput-boolean v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->trackActivities:Z

    const/16 v3, 0x7d0

    iput v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->minTimeBetweenCrashesMs:I

    const v3, 0x7f0803d2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->errorDrawable:Ljava/lang/Integer;

    const/4 v3, 0x0

    iput-object v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->restartActivityClass:Ljava/lang/Class;

    const-class v3, Lbulksenderwa/marketingviawa/wabulksender/activities/CustomCrashActivity;

    iput-object v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->errorActivityClass:Ljava/lang/Class;

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication$MyCustomEventListener;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const-class v5, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication$MyCustomEventListener;

    invoke-virtual {v5}, Ljava/lang/Class;->getEnclosingClass()Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, Ljava/lang/Class;->getModifiers()I

    move-result v5

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The event listener cannot be an inner or anonymous class, because it will need to be serialized. Change it to a class of its own, or make it a static inner class."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_1
    iput-object v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->eventListener:Lcat/ereza/customactivityoncrash/CustomActivityOnCrash$EventListener;

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication$MyCustomCrashDataCollector;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const-class v5, Lbulksenderwa/marketingviawa/wabulksender/application/BaseApplication$MyCustomCrashDataCollector;

    invoke-virtual {v5}, Ljava/lang/Class;->getEnclosingClass()Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_5

    invoke-virtual {v5}, Ljava/lang/Class;->getModifiers()I

    move-result v5

    invoke-static {v5}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The custom data collector cannot be an inner or anonymous class, because it will need to be serialized. Change it to a class of its own, or make it a static inner class."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_2
    iput-object v3, v4, Lcat/ereza/customactivityoncrash/config/CaocConfig;->customCrashDataCollector:Lcat/ereza/customactivityoncrash/CustomActivityOnCrash$CustomCrashDataCollector;

    sput-object v4, Lcat/ereza/customactivityoncrash/CustomActivityOnCrash;->config:Lcat/ereza/customactivityoncrash/config/CaocConfig;

    :try_start_0
    const-string v3, "javax.xml.stream.XMLInputFactory"

    invoke-static {v3, v2}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "javax.xml.stream.XMLOutputFactory"

    invoke-static {v3, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "javax.xml.stream.XMLEventFactory"

    invoke-static {v3, v0}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "org.apache.poi.javax.xml.stream.XMLInputFactory"

    invoke-static {v3, v2}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v2, "org.apache.poi.javax.xml.stream.XMLOutputFactory"

    invoke-static {v2, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v1, "org.apache.poi.javax.xml.stream.XMLEventFactory"

    invoke-static {v1, v0}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p0}, Lio/paperdb/Paper;->init(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_preferences"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/pixplicity/easyprefs/library/Prefs;->mPrefs:Landroid/content/SharedPreferences;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already initialized"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
