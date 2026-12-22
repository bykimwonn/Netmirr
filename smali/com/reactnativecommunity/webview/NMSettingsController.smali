.class public final Lcom/reactnativecommunity/webview/NMSettingsController;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final NAV_DUR_MS:J = 0x140L

.field private static final NAV_EASE:Landroid/view/animation/Interpolator;

.field private static final RIGHT_DOTS_H:I = 0x3

.field private static final RIGHT_INFO_MENU:I = 0x4

.field private static final RIGHT_MENU_ONLY:I = 0x2

.field private static final RIGHT_NONE:I = 0x0

.field private static final RIGHT_SEARCH_MENU:I = 0x1

.field private static sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;


# instance fields
.field private activeDropdownBox:Landroid/widget/LinearLayout;

.field private final activityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private dropdownOverlay:Landroid/widget/FrameLayout;

.field private isAnimatingClose:Z

.field private isShowing:Z

.field private final onPageResumeHooks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private pageContainer:Landroid/widget/FrameLayout;

.field private final pageIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final pageViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

.field private rootOverlay:Landroid/widget/FrameLayout;

.field private topInsetPx:I

.field private uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 53
    nop

    .line 54
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const v2, 0x3eb851ec    # 0.36f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v3, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 55
    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 57
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    .line 72
    const/4 v0, 0x0

    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    .line 73
    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    .line 74
    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    .line 77
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    .line 78
    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->load(Landroid/content/Context;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v0

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    .line 79
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    invoke-static {p1, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolvePalette(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    move-result-object v0

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    .line 80
    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolveTopInset(Landroid/app/Activity;)I

    move-result p1

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    .line 81
    return-void
.end method

.method synthetic constructor <init>(Landroid/app/Activity;Lcom/reactnativecommunity/webview/NMSettingsController$1;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;-><init>(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$000()Lcom/reactnativecommunity/webview/NMSettingsController;
    .locals 1

    .line 45
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    return-object v0
.end method

.method static synthetic access$002(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsController;
    .locals 0

    .line 45
    sput-object p0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    return-object p0
.end method

.method static synthetic access$100(Lcom/reactnativecommunity/webview/NMSettingsController;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearanceHub(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildFeedbackReportPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAdvancedPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBetaPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;Landroid/widget/LinearLayout;[Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/reactnativecommunity/webview/NMSettingsController;->filterCard(Landroid/view/View;Landroid/widget/LinearLayout;[Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearancePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildQualityPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Landroid/content/Context;)Z
    .locals 0

    .line 45
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->isSystemDark(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/reactnativecommunity/webview/NMSettingsController;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->detachImmediate()V

    return-void
.end method

.method static synthetic access$2000(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRefreshRatePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildSystemIntensityPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAssistivePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Z)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBlurIntensityPage(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->showInternal(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/reactnativecommunity/webview/NMSettingsController;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->handleBackInternal()V

    return-void
.end method

.method static synthetic access$600(Lcom/reactnativecommunity/webview/NMSettingsController;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    return-void
.end method

.method static synthetic access$700(Lcom/reactnativecommunity/webview/NMSettingsController;)Landroid/widget/FrameLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$800(Lcom/reactnativecommunity/webview/NMSettingsController;)Landroid/widget/FrameLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$900(Lcom/reactnativecommunity/webview/NMSettingsController;)Landroid/widget/LinearLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activeDropdownBox:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V
    .locals 2

    .line 2149
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2150
    const/high16 v0, 0x41580000    # 13.5f

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2152
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2153
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2154
    invoke-direct {p0, p1, p3, p4}, Lcom/reactnativecommunity/webview/NMSettingsController;->makeSliderLabelRow(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2155
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42080000    # 34.0f

    invoke-static {p1, p4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p4

    const/4 v1, -0x1

    invoke-direct {p3, v1, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p5, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2157
    new-instance p3, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {p3}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    .line 2158
    const/4 p4, 0x0

    iput p4, p3, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 2159
    const/high16 p5, -0x80000000

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p5, v1}, Landroid/widget/GridLayout;->spec(IF)Landroid/widget/GridLayout$Spec;

    move-result-object p5

    iput-object p5, p3, Landroid/widget/GridLayout$LayoutParams;->columnSpec:Landroid/widget/GridLayout$Spec;

    .line 2160
    const/high16 p5, 0x41000000    # 8.0f

    if-eqz p6, :cond_0

    invoke-static {p1, p5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, p4

    :goto_0
    iput v1, p3, Landroid/widget/GridLayout$LayoutParams;->leftMargin:I

    .line 2161
    if-eqz p6, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p1, p5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p4

    :goto_1
    iput p4, p3, Landroid/widget/GridLayout$LayoutParams;->rightMargin:I

    .line 2162
    const/high16 p4, 0x41200000    # 10.0f

    invoke-static {p1, p4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, p3, Landroid/widget/GridLayout$LayoutParams;->bottomMargin:I

    .line 2163
    invoke-virtual {p2, v0, p3}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2164
    return-void
.end method

.method private buildAdvancedPage(Landroid/content/Context;)Landroid/view/View;
    .locals 18

    .line 1156
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1157
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1158
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$36;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$36;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Advanced"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1162
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 1163
    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->getPreferredRefreshRate(Landroid/app/Activity;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x5a

    .line 1164
    :goto_0
    invoke-static/range {p1 .. p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->isAssistiveButtonEnabled(Landroid/content/Context;)Z

    move-result v12

    .line 1166
    new-instance v13, Landroid/widget/ScrollView;

    invoke-direct {v13, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1167
    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1168
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1169
    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1170
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1171
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v10, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v15, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1173
    const-string v1, "DISPLAY"

    iget-object v2, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1174
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1175
    nop

    .line 1176
    if-nez v0, :cond_1

    const-string v0, "Active: Dynamic / Variable (VRR)"

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Active: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Hz display mode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v5, v0

    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$37;

    invoke-direct {v6, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$37;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    .line 1175
    const/16 v1, 0xe

    const v2, -0x83c513

    const v3, -0xa4de4a

    const-string v4, "Screen Refresh Rate"

    const/16 v16, 0x1

    move-object/from16 v0, p0

    move-object/from16 v17, v6

    move/from16 v6, v16

    move-object v14, v8

    move-object/from16 v8, v17

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1180
    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1182
    const-string v0, "VISUAL EFFECTS"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1183
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v14

    .line 1184
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$38;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$38;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0x15

    const v2, -0x13b767

    const v3, -0x3fd92d

    const-string v4, "System Intensity"

    const-string v5, "Blur intensity, transparency & Liquid Glass"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1189
    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1191
    const-string v0, "ASSISTIVE"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1192
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v14

    .line 1193
    nop

    .line 1194
    if-eqz v12, :cond_2

    const-string v0, "Floating S-Button: On"

    goto :goto_2

    :cond_2
    const-string v0, "Floating S-Button: Off"

    :goto_2
    move-object v5, v0

    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$39;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$39;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    .line 1193
    const/4 v1, 0x1

    const v2, -0xf15a17

    const v3, -0xfd7b39

    const-string v4, "Assistive"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1198
    invoke-virtual {v15, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1200
    invoke-virtual {v13, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1201
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1202
    return-object v11
.end method

.method private buildAppearanceHub(Landroid/content/Context;)Landroid/view/View;
    .locals 16

    .line 910
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 911
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 912
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$25;

    invoke-direct {v4, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$25;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$26;

    invoke-direct {v5, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$26;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/4 v6, 0x0

    const-string v1, "Appearance & Playback"

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 932
    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 933
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 934
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 935
    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 936
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 937
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v14, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 939
    const-string v0, "DISPLAY & MEDIA"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 940
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v15

    .line 942
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$27;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$27;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xb

    const v2, -0x9c990f

    const v3, -0xb0b91b

    const-string v4, "Appearance"

    const-string v5, "Dark Mode, Follow system & AMOLED Dark"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 946
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 948
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    const-string v1, "low"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Low"

    goto :goto_0

    :cond_0
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    const-string v1, "medium"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Medium"

    goto :goto_0

    :cond_1
    const-string v0, "High"

    .line 949
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Default playback: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$28;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$28;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xc

    const v2, -0xeb475a

    const v3, -0xf26b78

    const-string v4, "Video Quality"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 954
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 955
    invoke-virtual {v12, v14}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 956
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 957
    return-object v11
.end method

.method private buildAppearancePage(Landroid/content/Context;)Landroid/view/View;
    .locals 10

    .line 961
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 962
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 963
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsController$29;

    invoke-direct {v7, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$29;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v8, 0x0

    const-string v3, "Appearance"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 967
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 968
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 969
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 970
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 971
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 972
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v1, v5, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 974
    const-string v1, "THEME MODE"

    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 975
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 977
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v5, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 978
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v6, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 979
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v7, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 981
    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->isSystemDark(Landroid/content/Context;)Z

    move-result v8

    .line 982
    iget-object v9, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v9, v9, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    if-eqz v9, :cond_0

    goto :goto_0

    :cond_0
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v8, v8, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    const-string v9, "dark"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 983
    :goto_0
    invoke-virtual {v5, v8, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 984
    iget-object v9, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v9, v9, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    invoke-virtual {v6, v9, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 985
    iget-object v9, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v9, v9, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->amoled:Z

    invoke-virtual {v7, v9, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 987
    if-eqz v8, :cond_1

    const-string v8, "Grey dark mode enabled"

    goto :goto_1

    :cond_1
    const-string v8, "Light mode active"

    :goto_1
    const-string v9, "Dark Mode"

    invoke-direct {p0, p1, v9, v8, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 988
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 989
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1, v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 990
    const-string v8, "Follow system"

    const-string v9, "Follow your device Dark/Light theme"

    invoke-direct {p0, p1, v8, v9, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 991
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 992
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 994
    const-string v1, "OLED DISPLAY"

    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1, v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 995
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 996
    const-string v8, "Amoled Dark"

    const-string v9, "Switch on for pure black OLED theme"

    invoke-direct {p0, p1, v8, v9, v7}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 997
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 998
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1000
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$30;

    invoke-direct {v1, p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$30;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v5, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1010
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$31;

    invoke-direct {v1, p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$31;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v6, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1019
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$32;

    invoke-direct {v1, p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$32;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1032
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1033
    const-string v5, "Turning Dark Mode off switches the entire app interface to optimized Light Mode while keeping the video player dark. Enable Follow system to match your device theme automatically."

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1034
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1035
    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v1, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1036
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v5, v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1037
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {p1, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v1, v7, v8, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1038
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1040
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1041
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1042
    return-object v0
.end method

.method private buildAssistivePage(Landroid/content/Context;)Landroid/view/View;
    .locals 22

    .line 1743
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1744
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1745
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$65;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$65;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Assistive"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1749
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/app/Activity;

    .line 1750
    invoke-static/range {p1 .. p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->isAssistiveButtonEnabled(Landroid/content/Context;)Z

    move-result v14

    .line 1752
    new-instance v15, Landroid/widget/ScrollView;

    invoke-direct {v15, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1753
    const/4 v8, 0x0

    invoke-virtual {v15, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1754
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1755
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1756
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1757
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v7, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1759
    const-string v0, "ON-SCREEN CONTROLS"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1760
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1762
    nop

    .line 1763
    if-eqz v14, :cond_0

    const-string v0, "On \u2014 Floating settings icon visible on screen"

    goto :goto_0

    :cond_0
    const-string v0, "Off \u2014 Floating settings icon is hidden"

    :goto_0
    move-object v5, v0

    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    .line 1762
    const/4 v1, 0x1

    const v2, -0xf15a17

    const v3, -0xfd7b39

    const-string v16, "S-Button"

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move-object/from16 v19, v4

    move-object/from16 v4, v16

    move-object/from16 v20, v6

    move/from16 v6, v17

    move-object/from16 v21, v7

    move-object/from16 v7, v19

    move-object/from16 v8, v18

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1765
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1766
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v2, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1767
    const/4 v3, 0x0

    invoke-virtual {v2, v14, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1768
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$66;

    invoke-direct {v4, v9, v13, v1, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$66;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/app/Activity;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1776
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$67;

    invoke-direct {v1, v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsController$67;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1779
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1780
    move-object/from16 v1, v20

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1781
    move-object/from16 v0, v21

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1783
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1784
    const-string v2, "Turn on S-Button to show the floating quick-settings icon on the bottom right corner of the screen."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1785
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1786
    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1787
    iget-object v2, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1788
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v10, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v5, v6, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1789
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1791
    invoke-virtual {v15, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1792
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1793
    return-object v11
.end method

.method private buildBetaPage(Landroid/content/Context;)Landroid/view/View;
    .locals 10

    .line 2020
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2021
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2022
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsController$73;

    invoke-direct {v7, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$73;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v8, 0x0

    const-string v3, "Beta Testing"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2026
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2027
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2028
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2029
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2030
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 2031
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-static {p1, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v5, v7, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2033
    const-string v5, "BETA PROGRAM"

    iget-object v7, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2034
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 2035
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v7, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 2036
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v8, v8, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    invoke-virtual {v7, v8, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 2037
    nop

    .line 2038
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v8, v8, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    if-eqz v8, :cond_0

    const-string v8, "On \u2014 Experimental features unlocked"

    goto :goto_0

    :cond_0
    const-string v8, "Off \u2014 Enable to access upcoming beta features"

    .line 2037
    :goto_0
    const-string v9, "Enable Beta Testing"

    invoke-direct {p0, p1, v9, v8, v7}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 2039
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout;

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 2040
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2041
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2043
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2044
    const-string v8, "Hardware Native Compositor & Multi-Audio Offline Engine active in NetMirror v3.8.0."

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2045
    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2046
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v8, v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2047
    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {p1, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v5, v8, v9, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2048
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v6, v6, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    if-eqz v6, :cond_1

    move v6, v3

    goto :goto_1

    :cond_1
    const/16 v6, 0x8

    :goto_1
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2049
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2051
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$74;

    invoke-direct {v6, p0, v1, v5, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$74;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v7, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 2061
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2062
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2063
    return-object v0
.end method

.method private buildBlurIntensityPage(Landroid/content/Context;Z)Landroid/view/View;
    .locals 22

    .line 1329
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1330
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1331
    const-string v12, "Home Floating Bar"

    const-string v13, "Transparent Blur"

    if-eqz v9, :cond_0

    move-object v1, v12

    goto :goto_0

    :cond_0
    move-object v1, v13

    :goto_0
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$46;

    invoke-direct {v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$46;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1335
    new-instance v14, Landroid/widget/ScrollView;

    invoke-direct {v14, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1336
    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1337
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1338
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1339
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v8, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1340
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v8, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v6, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1342
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    const/high16 v4, 0x41500000    # 13.0f

    const/high16 v3, 0x41400000    # 12.0f

    if-eqz v1, :cond_2

    .line 1343
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1344
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Liquid Glass is currently enabled. Turn off Liquid Glass to customize "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v9, :cond_1

    goto :goto_1

    :cond_1
    move-object v12, v13

    :goto_1
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, " manually."

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1345
    const v2, -0x440dc

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1346
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1347
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v1, v11, v15, v2, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1348
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1351
    :cond_2
    if-eqz v9, :cond_3

    const-string v1, "FLOATING BAR INTENSITY"

    goto :goto_2

    :cond_3
    const-string v1, "BLUR & TRANSPARENCY"

    :goto_2
    iget-object v2, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1352
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 1353
    invoke-static {v8, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1354
    invoke-virtual {v11, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1356
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    if-eqz v9, :cond_4

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockBlurPx:I

    goto :goto_3

    :cond_4
    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->blurPx:I

    .line 1357
    :goto_3
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    if-eqz v9, :cond_5

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockTransPct:I

    goto :goto_4

    :cond_5
    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->transPct:I

    :goto_4
    move v12, v1

    .line 1359
    new-instance v13, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;

    invoke-direct {v13, v8, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;-><init>(Landroid/content/Context;Z)V

    .line 1360
    invoke-virtual {v13, v0, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->setParams(II)V

    .line 1362
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1363
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v15, "px"

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1364
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1365
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1366
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1367
    const v1, 0x3f6147ae    # 0.88f

    invoke-static {v15, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 1368
    const-string v5, "Reset"

    invoke-virtual {v15, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1369
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1370
    invoke-virtual {v15, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1371
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1372
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v4, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    invoke-static {v8, v1, v4, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1373
    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v8, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    move-object/from16 v18, v10

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v8, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    move-object/from16 v19, v5

    invoke-static {v8, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v8, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v15, v1, v3, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1374
    if-eqz v9, :cond_6

    const-string v1, "Floating Bar Blur"

    goto :goto_5

    :cond_6
    const-string v1, "Blur Intensity"

    :goto_5
    invoke-direct {v7, v8, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->makeSliderLabelRow(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1375
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1376
    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v8, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1377
    invoke-virtual {v1, v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1378
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1380
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    const/high16 v1, 0x42200000    # 40.0f

    int-to-float v0, v0

    const/4 v3, 0x0

    invoke-direct {v5, v8, v3, v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1381
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-virtual {v5, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setEnabled(Z)V

    .line 1382
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$47;

    move-object v0, v1

    move-object v10, v1

    move-object/from16 v16, v14

    const v14, 0x3f6147ae    # 0.88f

    move-object/from16 v1, p0

    move-object/from16 v20, v2

    move/from16 v3, p2

    move/from16 v17, v4

    const/high16 v14, 0x41500000    # 13.0f

    move-object v4, v13

    move-object v14, v5

    move-object/from16 v9, v19

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/reactnativecommunity/webview/NMSettingsController$47;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;Landroid/content/Context;)V

    invoke-virtual {v14, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1393
    new-instance v10, Lcom/reactnativecommunity/webview/NMSettingsController$48;

    move-object v0, v10

    move/from16 v2, p2

    move-object v3, v14

    move-object/from16 v4, v20

    move-object v5, v13

    move-object/from16 v21, v6

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController$48;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;Landroid/content/Context;)V

    invoke-virtual {v15, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1406
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1408
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1409
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1410
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1411
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1412
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1413
    const v0, 0x3f6147ae    # 0.88f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 1414
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1415
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1416
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1417
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1418
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v2, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    invoke-static {v8, v1, v2, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1419
    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {v8, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v8, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v10, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1420
    if-eqz p2, :cond_7

    const-string v0, "Floating Bar Transparency"

    goto :goto_6

    :cond_7
    const-string v0, "Transparency Intensity"

    :goto_6
    invoke-direct {v7, v8, v0, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->makeSliderLabelRow(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1421
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1422
    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1423
    invoke-virtual {v0, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1424
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v1, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1425
    const/high16 v14, 0x41600000    # 14.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1426
    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1428
    new-instance v15, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    const/high16 v0, 0x42c80000    # 100.0f

    int-to-float v1, v12

    const/4 v2, 0x0

    invoke-direct {v15, v8, v2, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1429
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setEnabled(Z)V

    .line 1430
    new-instance v12, Lcom/reactnativecommunity/webview/NMSettingsController$49;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object v2, v6

    move/from16 v3, p2

    move-object v4, v13

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/reactnativecommunity/webview/NMSettingsController$49;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;Landroid/content/Context;)V

    invoke-virtual {v15, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1441
    new-instance v12, Lcom/reactnativecommunity/webview/NMSettingsController$50;

    move-object v0, v12

    move/from16 v2, p2

    move-object v3, v15

    move-object v4, v6

    move-object v5, v13

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController$50;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;Landroid/content/Context;)V

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1454
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1456
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43280000    # 168.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v9, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1457
    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1458
    invoke-virtual {v11, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1459
    move-object/from16 v0, v21

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1461
    move-object/from16 v1, v16

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1462
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v9, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v18

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1463
    return-object v2
.end method

.method private buildFeedbackReportPage(Landroid/content/Context;)Landroid/view/View;
    .locals 20

    .line 1797
    move-object/from16 v9, p0

    move-object/from16 v7, p1

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1798
    const/4 v8, 0x1

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1799
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$68;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$68;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Feedback & Bug Report"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1803
    new-instance v11, Landroid/widget/ScrollView;

    invoke-direct {v11, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1804
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1805
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1806
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1807
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1808
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v7, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42600000    # 56.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v13, v1, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1810
    const-string v1, "Feedback"

    const-string v3, "Feature Request"

    const-string v4, "Bug Report"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v6

    .line 1811
    const-string v1, "feedback"

    const-string v3, "enhancement"

    const-string v4, "bug"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v14

    .line 1812
    filled-new-array {v12}, [I

    move-result-object v5

    .line 1814
    const-string v1, "REPORT TYPE"

    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v1, v3}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1815
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;

    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-direct {v1, v7, v6, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;-><init>(Landroid/content/Context;[Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1816
    invoke-virtual {v1, v12, v12, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;->setSelectedIndex(IZZ)V

    .line 1817
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v15, -0x1

    invoke-direct {v3, v15, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1819
    const-string v3, "DETAILS"

    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v3, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1820
    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v3}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1821
    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1822
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1824
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1825
    const-string v2, "Summary / Title"

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1826
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1827
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1828
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1829
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v4, v12, v12, v12, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1830
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1832
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1833
    const-string v4, "e.g. Prime Video settings menu or feature idea"

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1834
    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1835
    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1836
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1837
    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1838
    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 1839
    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 1840
    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 1841
    invoke-virtual {v2, v8, v12, v8, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1842
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1843
    iget-object v15, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v15, v15, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    const/high16 v16, 0x10000000

    const v17, 0x18ffffff

    if-eqz v15, :cond_0

    move/from16 v15, v16

    goto :goto_0

    :cond_0
    move/from16 v15, v17

    :goto_0
    invoke-virtual {v0, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1844
    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v15

    invoke-virtual {v0, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1845
    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v7, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v15, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v15, v15, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v0, v4, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1846
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1847
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/4 v4, -0x1

    invoke-direct {v0, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1849
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1850
    const-string v4, "Description"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1851
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1852
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1853
    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1854
    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 v18, v10

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v15, v4, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1855
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1857
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1858
    const-string v0, "Describe steps to reproduce, expected behavior, or your feature request..."

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1859
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1860
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1861
    const/high16 v0, 0x41680000    # 14.5f

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1862
    const v0, 0x800033

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setGravity(I)V

    .line 1863
    const v0, 0x24001

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 1864
    const/4 v0, 0x4

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setMinLines(I)V

    .line 1865
    const/16 v0, 0x8

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 1866
    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 1867
    invoke-virtual {v4, v8, v12, v8, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1868
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1869
    iget-object v8, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v8, v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    if-eqz v8, :cond_1

    move/from16 v8, v16

    goto :goto_1

    :cond_1
    move/from16 v8, v17

    :goto_1
    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1870
    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v0, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1871
    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v8, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v8, v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v0, v10, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1872
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1873
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v10, -0x1

    invoke-direct {v0, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1874
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1876
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$69;

    invoke-direct {v0, v9, v5, v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsController$69;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;[ILandroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;->setOnTabSelectListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs$OnTabSelectListener;)V

    .line 1893
    const-string v0, "DIAGNOSTICS"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1894
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1895
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v1, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1896
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1897
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1898
    const v10, 0x3f7ae148    # 0.98f

    invoke-static {v8, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 1899
    const/4 v10, 0x1

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1900
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1901
    const/16 v3, 0x10

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1902
    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v7, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v7, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    move-object/from16 v17, v11

    invoke-static {v7, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v7, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v8, v12, v3, v11, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1904
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1905
    const/4 v10, 0x1

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1907
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1908
    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1909
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1910
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1911
    const-string v12, "Diagnostic Log"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1912
    const/high16 v12, 0x41800000    # 16.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1913
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1914
    iget-object v12, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1915
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1917
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1918
    const-string v12, "BETA"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1919
    const/high16 v12, 0x41200000    # 10.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1920
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1921
    const/4 v12, -0x1

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1922
    const/high16 v12, 0x40e00000    # 7.0f

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 v16, v14

    const/high16 v14, 0x40000000    # 2.0f

    move-object/from16 v19, v6

    invoke-static {v7, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v7, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v11, v15, v6, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1923
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1924
    const v12, -0x2688fa

    invoke-virtual {v6, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1925
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v14

    invoke-virtual {v6, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1926
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1927
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v6, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1928
    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1929
    invoke-virtual {v10, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1930
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1932
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1933
    const-string v10, "Off \u2022 Currently in Beta mode \u2014 log collection is inactive"

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1934
    const/high16 v10, 0x41480000    # 12.5f

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1935
    const v11, -0xa61f5

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1936
    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {v7, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v14, 0x0

    invoke-virtual {v6, v14, v12, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1937
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1939
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v14, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1940
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1941
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsController$70;

    invoke-direct {v3, v9, v1}, Lcom/reactnativecommunity/webview/NMSettingsController$70;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1944
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsController$71;

    invoke-direct {v3, v9, v6, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$71;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1953
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1954
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1956
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (Android "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", API "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1957
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1958
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Target Repository: smartworldarafath/Netmirror\nAttached metadata: NetMirror v3.8.0 \u2022 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1959
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1960
    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1961
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1962
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v7, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v7, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v0, v3, v6, v1, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1963
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1965
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1966
    const v0, 0x3f75c28f    # 0.96f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 1967
    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1968
    const-string v0, "Submit to GitHub Repo"

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1969
    const/4 v0, -0x1

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1970
    const/high16 v0, 0x41780000    # 15.5f

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1971
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1972
    const/16 v0, 0x11

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 1973
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v7, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v7, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v10, v1, v6, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1974
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, -0x1af6ec

    const v6, -0x46e3e4

    filled-new-array {v3, v6}, [I

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1975
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1976
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1977
    new-instance v11, Lcom/reactnativecommunity/webview/NMSettingsController$72;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object v3, v4

    move-object/from16 v4, p1

    move-object/from16 v6, v19

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController$72;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;[I[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2012
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2014
    move-object/from16 v0, v17

    invoke-virtual {v0, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2015
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v18

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2016
    return-object v2
.end method

.method private buildLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;
    .locals 43

    .line 1468
    move-object/from16 v11, p0

    move-object/from16 v10, p1

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1469
    const/4 v8, 0x1

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1470
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$51;

    invoke-direct {v5, v11}, Lcom/reactnativecommunity/webview/NMSettingsController$51;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Liquid Glass"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1474
    new-instance v13, Landroid/widget/ScrollView;

    invoke-direct {v13, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1475
    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1476
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1477
    invoke-virtual {v15, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1478
    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v10, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1479
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v15, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1482
    const-string v0, "MATERIAL"

    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1483
    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1484
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v6, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1485
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    invoke-virtual {v6, v1, v14, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1486
    nop

    .line 1487
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    if-eqz v1, :cond_0

    const-string v1, "Enabled - Selected elements refractive glass active"

    goto :goto_0

    :cond_0
    const-string v1, "Off - Manual Transparent Blur & Floating Bar active"

    .line 1486
    :goto_0
    const-string v2, "Liquid Glass"

    invoke-direct {v11, v10, v2, v1, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1489
    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/TextView;

    .line 1490
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1491
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1494
    const-string v0, "APPLY TO"

    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1495
    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1496
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    invoke-direct {v4, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;-><init>(Landroid/content/Context;)V

    .line 1497
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    invoke-direct {v3, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;-><init>(Landroid/content/Context;)V

    .line 1498
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v4, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setRadioSelected(Z)V

    .line 1499
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v8

    invoke-virtual {v3, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setRadioSelected(Z)V

    .line 1501
    const-string v1, "Entire System"

    const-string v2, "Full-app glass shell across all surfaces"

    invoke-direct {v11, v10, v1, v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1502
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1503
    const-string v8, "Under Dev"

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1504
    const v8, -0xa61f5

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1505
    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1506
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1507
    const v8, 0x33f59e0b

    const v7, 0x77f59e0b

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v10, v8, v7, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1508
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v10, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    move-object/from16 v19, v4

    invoke-static {v10, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v8, v14, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1509
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1511
    const-string v1, "Selected Elements"

    const-string v4, "Transparent Blur, Home Floating Bar & Glass controls"

    invoke-direct {v11, v10, v1, v4, v3}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1513
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1514
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1515
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1516
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1519
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1520
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1521
    const/16 v14, 0x10

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1522
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v14, 0x40000000    # 2.0f

    invoke-static {v10, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v4, v7, v14, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1523
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1524
    const-string v4, "MANUAL CONTROLS"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1525
    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1526
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1527
    const v4, 0x3da3d70a    # 0.08f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1528
    iget-object v4, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1529
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct {v4, v9, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1531
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1532
    const-string v1, "Reset Defaults"

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1533
    const v7, -0x10bbbc

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1534
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1535
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1536
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v4, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v10, v1, v4, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1537
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    move-object/from16 v23, v2

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v9, v4, v14, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1538
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1539
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1542
    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v14

    .line 1543
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1544
    invoke-virtual {v14, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1546
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;

    invoke-direct {v2, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;-><init>(Landroid/content/Context;)V

    .line 1547
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$52;

    invoke-direct {v1, v11, v2}, Lcom/reactnativecommunity/webview/NMSettingsController$52;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;)V

    .line 1554
    new-instance v0, Landroid/widget/GridLayout;

    invoke-direct {v0, v10}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    .line 1555
    const/4 v7, 0x2

    invoke-virtual {v0, v7}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 1557
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v24, v9

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v25, v12

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1558
    move-object/from16 v26, v13

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v27, v8

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v28, v15

    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1560
    move-object/from16 v29, v14

    new-instance v14, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    move-object/from16 v30, v0

    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgSize:I

    int-to-float v0, v0

    move-object/from16 v31, v1

    const/high16 v1, 0x42200000    # 40.0f

    move-object/from16 v32, v2

    const/high16 v2, 0x43a00000    # 320.0f

    invoke-direct {v14, v10, v1, v2, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1562
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDepth:F

    const/4 v1, 0x0

    move-object/from16 v33, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v1, v3, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1563
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v3, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgBend:F

    move-object/from16 v34, v2

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v0, v10, v1, v2, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1564
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v2, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDisp:F

    move-object/from16 v21, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {v3, v10, v1, v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1565
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgZoom:F

    const v1, 0x3f4ccccd    # 0.8f

    move-object/from16 v35, v3

    const/high16 v3, 0x40200000    # 2.5f

    invoke-direct {v2, v10, v1, v3, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1566
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgFrost:F

    const/high16 v1, 0x41a00000    # 20.0f

    move-object/from16 v36, v2

    const/4 v2, 0x0

    invoke-direct {v3, v10, v2, v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1568
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$53;

    move-object/from16 v1, v30

    move-object v0, v2

    move-object/from16 v30, v31

    move-object/from16 v31, v1

    move-object/from16 v1, p0

    move-object/from16 v37, v23

    move-object/from16 v23, v2

    move-object v2, v7

    move-object/from16 v38, v33

    move-object/from16 v33, v3

    move-object v3, v9

    move/from16 v40, v4

    move-object/from16 v39, v19

    move-object v4, v12

    move-object/from16 v41, v5

    move-object v5, v13

    move-object/from16 v42, v6

    move-object v6, v8

    move-object/from16 v19, v7

    move-object v7, v15

    invoke-direct/range {v0 .. v7}, Lcom/reactnativecommunity/webview/NMSettingsController$53;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 1578
    invoke-interface/range {v23 .. v23}, Ljava/lang/Runnable;->run()V

    .line 1579
    invoke-interface/range {v30 .. v30}, Ljava/lang/Runnable;->run()V

    .line 1581
    const-string v3, "Size"

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v31

    move-object/from16 v4, v19

    move-object v5, v14

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1582
    const-string v3, "Depth"

    const/4 v6, 0x1

    move-object v4, v9

    move-object/from16 v5, v34

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1583
    const-string v3, "Bend"

    const/4 v6, 0x0

    move-object v4, v12

    move-object/from16 v5, v21

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1584
    const-string v3, "Dispersion"

    const/4 v6, 0x1

    move-object v4, v13

    move-object/from16 v5, v35

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1585
    const-string v3, "Zoom"

    const/4 v6, 0x0

    move-object v4, v8

    move-object/from16 v5, v36

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1586
    const-string v3, "Frost"

    const/4 v6, 0x1

    move-object v4, v15

    move-object/from16 v5, v33

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1588
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$54;

    move-object/from16 v8, v23

    move-object/from16 v9, v30

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$54;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-virtual {v14, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1595
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$55;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$55;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v6, v34

    invoke-virtual {v6, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1602
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$56;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$56;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v7, v21

    invoke-virtual {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1609
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$57;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$57;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v12, v35

    invoke-virtual {v12, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1616
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$58;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$58;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v13, v36

    invoke-virtual {v13, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1623
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$59;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$59;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v15, v33

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1631
    move-object/from16 v0, v29

    move-object/from16 v1, v31

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1632
    move-object/from16 v5, v28

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1635
    const-string v0, "LIVE PREVIEW"

    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1636
    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1637
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    move/from16 v2, v40

    invoke-virtual {v4, v2, v1, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1639
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1640
    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1641
    const/16 v2, 0x10

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1642
    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v3, v1, v1, v1, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1644
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1645
    const-string v1, "Preview"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1646
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1647
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1648
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1649
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v2, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    move-object/from16 v19, v4

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v10, v1, v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1650
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v10, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v10, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v5, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1651
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1652
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct {v1, v5, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1654
    const v0, -0x68cea

    const v1, -0x10bbbc

    filled-new-array {v1, v0}, [I

    move-result-object v0

    const v1, -0xef467f

    const v2, -0xf15a17

    filled-new-array {v1, v2}, [I

    move-result-object v1

    const v2, -0xf08992

    const v4, -0xf7d0b7

    filled-new-array {v2, v4}, [I

    move-result-object v2

    const v4, -0x822c04

    const v5, -0xfce6da

    filled-new-array {v4, v5}, [I

    move-result-object v4

    const v5, -0x70504

    move-object/from16 v17, v3

    const v3, -0x342a1f

    filled-new-array {v5, v3}, [I

    move-result-object v3

    filled-new-array {v0, v1, v2, v4, v3}, [[I

    move-result-object v18

    .line 1661
    const/4 v5, 0x5

    new-array v4, v5, [Landroid/widget/FrameLayout;

    .line 1662
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v5, :cond_2

    .line 1663
    nop

    .line 1664
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1665
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1666
    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v10, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 1667
    invoke-virtual {v1, v5, v5, v5, v5}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1668
    const/4 v5, 0x3

    if-ne v3, v5, :cond_1

    const v5, -0x19000001

    const/high16 v2, 0x41700000    # 15.0f

    move-object/from16 v21, v4

    const/4 v4, 0x0

    invoke-static {v10, v4, v5, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    goto :goto_2

    :cond_1
    move-object/from16 v21, v4

    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1670
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1671
    aget-object v4, v18, v3

    const/4 v5, 0x0

    aget v4, v4, v5

    aget-object v5, v18, v3

    const/16 v16, 0x1

    aget v5, v5, v16

    invoke-static {v4, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeCircleGradient(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1672
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1674
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1675
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v10, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1676
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$60;

    move-object v0, v2

    move-object/from16 v23, v8

    move-object v8, v1

    move-object/from16 v1, p0

    move-object/from16 v33, v15

    move-object v15, v2

    move-object/from16 v2, v32

    move-object/from16 v36, v13

    move-object/from16 v13, v17

    move/from16 v17, v3

    move-object/from16 v35, v12

    move-object/from16 v12, v19

    move-object/from16 v19, v21

    move/from16 v21, v4

    move-object/from16 v4, v19

    move-object/from16 v34, v6

    move-object/from16 v22, v7

    move-object/from16 v7, v28

    const/16 v20, 0x5

    move-object v6, v5

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/reactnativecommunity/webview/NMSettingsController$60;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;I[Landroid/widget/FrameLayout;Landroid/content/Context;)V

    invoke-virtual {v8, v15}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1686
    aput-object v8, v19, v17

    .line 1687
    invoke-virtual {v13, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1662
    add-int/lit8 v3, v17, 0x1

    move-object/from16 v17, v13

    move/from16 v5, v20

    move-object/from16 v7, v22

    move-object/from16 v8, v23

    move-object/from16 v15, v33

    move-object/from16 v6, v34

    move-object/from16 v13, v36

    move-object/from16 v19, v12

    move-object/from16 v12, v35

    goto/16 :goto_1

    .line 1689
    :cond_2
    move-object/from16 v34, v6

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    move-object/from16 v35, v12

    move-object/from16 v36, v13

    move-object/from16 v33, v15

    move-object/from16 v13, v17

    move-object/from16 v12, v19

    move-object/from16 v7, v28

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1690
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43520000    # 210.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v1, v32

    invoke-virtual {v12, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1691
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1693
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$61;

    move-object/from16 v1, v41

    invoke-direct {v0, v11, v1, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$61;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v1, v42

    invoke-virtual {v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1702
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$62;

    move-object/from16 v3, v38

    move-object/from16 v1, v39

    invoke-direct {v0, v11, v1, v3, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$62;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Landroid/content/Context;)V

    move-object/from16 v4, v37

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1711
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$63;

    invoke-direct {v0, v11, v1, v3, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$63;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Landroid/content/Context;)V

    move-object/from16 v1, v27

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1720
    new-instance v12, Lcom/reactnativecommunity/webview/NMSettingsController$64;

    move-object v0, v12

    move-object/from16 v1, p0

    move v13, v2

    move-object v2, v14

    move-object/from16 v3, v34

    move-object/from16 v4, v22

    move-object/from16 v5, v35

    move-object/from16 v6, v36

    move-object v14, v7

    move-object/from16 v7, v33

    move-object/from16 v15, v24

    move-object/from16 v10, p1

    invoke-direct/range {v0 .. v10}, Lcom/reactnativecommunity/webview/NMSettingsController$64;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1737
    move-object/from16 v0, v26

    invoke-virtual {v0, v14}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1738
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v1, v13, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v25

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1739
    return-object v2
.end method

.method private buildQualityPage(Landroid/content/Context;)Landroid/view/View;
    .locals 16

    .line 1046
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1047
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1048
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$33;

    invoke-direct {v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$33;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Video Quality"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1052
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1053
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1054
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1055
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1056
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1057
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v8, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {v8, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v4, v5, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1059
    const-string v4, "PLAYBACK PREFERENCE"

    iget-object v5, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v4, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1060
    iget-object v4, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1061
    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 1062
    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1064
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1065
    const-string v11, "Select Video Quality"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1066
    const/high16 v11, 0x41840000    # 16.5f

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1067
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1068
    iget-object v11, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v11, v11, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1069
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1071
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1072
    const-string v11, "Automatically selects preferred stream quality when available"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1073
    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1074
    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1075
    const/high16 v12, 0x40400000    # 3.0f

    invoke-static {v8, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v8, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v6, v1, v12, v1, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1076
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1078
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;

    const-string v12, "Medium"

    const-string v14, "High"

    const-string v15, "Low"

    filled-new-array {v15, v12, v14}, [Ljava/lang/String;

    move-result-object v12

    iget-object v14, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-direct {v6, v8, v12, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;-><init>(Landroid/content/Context;[Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1079
    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v12, v12, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    const-string v14, "low"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    move v12, v1

    goto :goto_0

    :cond_0
    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v12, v12, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    const-string v14, "medium"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    move v12, v10

    goto :goto_0

    :cond_1
    const/4 v12, 0x2

    .line 1080
    :goto_0
    invoke-virtual {v6, v12, v1, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;->setSelectedIndex(IZZ)V

    .line 1081
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42280000    # 42.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v15, -0x1

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1082
    new-instance v12, Lcom/reactnativecommunity/webview/NMSettingsController$34;

    invoke-direct {v12, v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsController$34;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v6, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;->setOnTabSelectListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs$OnTabSelectListener;)V

    .line 1090
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$QualityCompareView;

    invoke-direct {v6, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$QualityCompareView;-><init>(Landroid/content/Context;)V

    .line 1091
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1092
    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1093
    invoke-virtual {v4, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1094
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1096
    const-string v4, "STREAMING QUALITY"

    iget-object v6, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1097
    iget-object v4, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1098
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1099
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1100
    const/16 v12, 0x10

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1101
    invoke-static {v8, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v8, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v6, v5, v12, v5, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1103
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1104
    const-string v12, "HD"

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1105
    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1106
    const/high16 v12, 0x41480000    # 12.5f

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1107
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1108
    const/16 v12, 0x11

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1109
    const v12, 0x26ffffff

    const/high16 v14, 0x41300000    # 11.0f

    const v15, -0x1af6ec

    invoke-static {v8, v15, v12, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1110
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42200000    # 40.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1112
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1113
    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v5, v12}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1114
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v10, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1115
    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v8, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v12, v14, v1, v13, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1116
    invoke-virtual {v6, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1118
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1119
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1120
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1121
    const-string v12, "1080p Full HD Streaming"

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1122
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1123
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1124
    iget-object v3, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1125
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1126
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1127
    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v10, v10, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->hd1080:Z

    if-eqz v10, :cond_2

    const-string v10, "Full HD 1080p streaming active"

    goto :goto_1

    :cond_2
    const-string v10, "Standard definition streaming"

    :goto_1
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1128
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1129
    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v10, v10, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1130
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1131
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v1, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1133
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v5, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1134
    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v10, v10, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->hd1080:Z

    invoke-virtual {v5, v10, v1, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1135
    new-instance v10, Lcom/reactnativecommunity/webview/NMSettingsController$35;

    invoke-direct {v10, v7, v3, v8}, Lcom/reactnativecommunity/webview/NMSettingsController$35;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v5, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1143
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1144
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1145
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1147
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1148
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x1

    invoke-direct {v2, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1149
    return-object v9
.end method

.method private buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;
    .locals 8

    .line 2102
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2103
    const v1, 0x3f79999a    # 0.975f

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 2104
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2105
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2106
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2107
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 2108
    invoke-virtual {v0, v4, v6, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2110
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2111
    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2112
    invoke-virtual {v0, p4, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2114
    new-instance p4, Landroid/widget/LinearLayout;

    invoke-direct {p4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2115
    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2116
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2117
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2118
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2119
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2120
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2121
    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2123
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2124
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2125
    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2126
    iget-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p3, p3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2127
    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p1, p3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, v2, p1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2128
    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2129
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2130
    return-object v0
.end method

.method private buildRefreshRatePage(Landroid/content/Context;)Landroid/view/View;
    .locals 23

    .line 1206
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1207
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1208
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$40;

    invoke-direct {v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$40;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Screen Refresh Rate"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1212
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/app/Activity;

    .line 1213
    const/16 v0, 0x5a

    if-eqz v11, :cond_0

    invoke-static {v11}, Lcom/reactnativecommunity/webview/NMDisplayController;->getPreferredRefreshRate(Landroid/app/Activity;)I

    move-result v1

    move v12, v1

    goto :goto_0

    :cond_0
    move v12, v0

    .line 1215
    :goto_0
    new-instance v13, Landroid/widget/ScrollView;

    invoke-direct {v13, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1216
    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1217
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1218
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1219
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1220
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v15, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1222
    const-string v1, "DISPLAY REFRESH RATE"

    iget-object v2, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1223
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1225
    const/16 v1, 0x3c

    const/16 v2, 0x78

    filled-new-array {v1, v0, v2, v14}, [I

    move-result-object v16

    .line 1226
    const-string v0, "120Hz (Ultra Smooth 120 FPS)"

    const-string v1, "Dynamic / Variable (VRR)"

    const-string v2, "60Hz (Standard)"

    const-string v3, "90Hz (Balanced)"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v17

    .line 1227
    const-string v0, "Peak fluid animations on high refresh rate displays"

    const-string v1, "Boosts to max Hz on touch, drops to lowest supported Hz (60Hz / 48Hz / 30Hz / 1Hz) when idle"

    const-string v2, "Standard smooth 60 FPS, maximum battery efficiency"

    const-string v3, "Enhanced fluid scrolling with balanced battery consumption"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v18

    .line 1233
    const/4 v5, 0x4

    new-array v4, v5, [Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    .line 1235
    move v3, v14

    :goto_1
    if-ge v3, v5, :cond_3

    .line 1236
    nop

    .line 1237
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    invoke-direct {v0, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;-><init>(Landroid/content/Context;)V

    aput-object v0, v4, v3

    .line 1238
    aget-object v0, v4, v3

    aget v1, v16, v3

    if-ne v12, v1, :cond_1

    move v1, v10

    goto :goto_2

    :cond_1
    move v1, v14

    :goto_2
    invoke-virtual {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setRadioSelected(Z)V

    .line 1239
    aget-object v0, v17, v3

    aget-object v1, v18, v3

    aget-object v2, v4, v3

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1240
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$41;

    move-object v0, v1

    move-object v10, v1

    move-object/from16 v1, p0

    move-object v14, v2

    move-object/from16 v2, v16

    move/from16 v19, v3

    move-object/from16 v20, v4

    move-object v4, v11

    move/from16 v21, v5

    move-object/from16 v5, p1

    move-object/from16 v22, v11

    move-object v11, v6

    move-object/from16 v6, v20

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController$41;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;[IILandroid/app/Activity;Landroid/content/Context;[Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)V

    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1255
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1256
    const/4 v0, 0x3

    move/from16 v14, v19

    if-ge v14, v0, :cond_2

    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1235
    :cond_2
    add-int/lit8 v3, v14, 0x1

    move-object v6, v11

    move-object/from16 v4, v20

    move/from16 v5, v21

    move-object/from16 v11, v22

    const/4 v10, 0x1

    const/4 v14, 0x0

    goto :goto_1

    .line 1258
    :cond_3
    move-object v11, v6

    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1260
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1261
    const-string v1, "Note: Default is 90Hz. If your device does not physically support a selected mode, standard 60Hz mode will be enforced automatically."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1262
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1263
    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1264
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1265
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v8, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1266
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1268
    invoke-virtual {v13, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1269
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1270
    return-object v9
.end method

.method private buildRootSettingsPage(Landroid/content/Context;)Landroid/view/View;
    .locals 38

    .line 728
    move-object/from16 v15, p0

    move-object/from16 v9, p1

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 729
    const/4 v7, 0x1

    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 731
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v9}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 732
    const-string v0, "Search settings..."

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 733
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 734
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 735
    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 736
    invoke-virtual {v13, v7}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 737
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v1, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    const/high16 v2, 0x41b80000    # 23.0f

    invoke-static {v9, v0, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 738
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v13, v1, v3, v0, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 739
    const/16 v0, 0x8

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 741
    nop

    .line 742
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$14;

    invoke-direct {v4, v15, v13, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$14;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/EditText;Landroid/content/Context;)V

    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$15;

    invoke-direct {v5, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$15;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Settings"

    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 770
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v12, -0x1

    invoke-direct {v0, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 771
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v9, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 772
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v9, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 773
    invoke-virtual {v14, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 775
    new-instance v11, Landroid/widget/ScrollView;

    invoke-direct {v11, v9}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 776
    const/4 v10, 0x0

    invoke-virtual {v11, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 777
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 778
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 779
    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v8, v1, v0, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 781
    const-string v0, "LIBRARY & PERSONALIZATION"

    iget-object v1, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v7

    .line 782
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 783
    iget-object v5, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$16;

    invoke-direct {v4, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$16;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/16 v1, 0x8

    const v2, -0xaae1

    const v3, -0x1ad1ec

    const-string v16, "History & Library"

    const-string v17, "History, Likes & Saved"

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v19, v4

    move-object/from16 v4, v16

    move-object/from16 v16, v5

    move-object/from16 v5, v17

    move-object v10, v6

    move/from16 v6, v18

    move-object v12, v7

    move-object/from16 v7, v16

    move-object/from16 v16, v14

    move-object v14, v8

    move-object/from16 v8, v19

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 787
    const-string v0, "history likes saved library watch my list"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 788
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 789
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 791
    nop

    .line 792
    invoke-direct/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->computeDownloadsSummary()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$17;

    invoke-direct {v6, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$17;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    .line 791
    const/16 v1, 0x9

    const v2, -0xef46a1

    const v3, -0xfa6997

    const-string v4, "Downloads"

    const/16 v19, 0x1

    move-object/from16 v0, p0

    move-object/from16 v20, v6

    move/from16 v6, v19

    move-object/from16 v19, v8

    move-object/from16 v8, v20

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 795
    const-string v0, "downloads offline movies series saved storage"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 796
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 797
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 799
    iget-object v7, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$18;

    invoke-direct {v6, v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$18;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xa

    const v2, -0x9c990f

    const v3, -0xb0b91b

    const-string v4, "Appearance & Playback"

    const-string v5, "Appearance, Themes & Video Quality"

    const/16 v20, 0x1

    move-object/from16 v0, p0

    move-object/from16 v21, v6

    move/from16 v6, v20

    move-object/from16 v20, v8

    move-object/from16 v8, v21

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 803
    const-string v0, "appearance playback theme dark light amoled video quality 1080p full hd"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 804
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 806
    const-string v0, "GENERAL & PREFERENCES"

    iget-object v1, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v7

    .line 807
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 808
    iget-object v5, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$19;

    invoke-direct {v4, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$19;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v1, 0x7

    const v2, -0xda9c15

    const v3, -0xe2b128

    const-string v21, "App Info"

    const-string v22, "Version v3.8.0 (Stable), architecture & details"

    const/16 v23, 0x1

    move-object/from16 v0, p0

    move-object/from16 v24, v4

    move-object/from16 v4, v21

    move-object/from16 v21, v5

    move-object/from16 v5, v22

    move-object/from16 v25, v6

    move/from16 v6, v23

    move-object/from16 v26, v7

    move-object/from16 v7, v21

    move-object/from16 v21, v8

    move-object/from16 v8, v24

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 813
    const-string v0, "app info version build package sdk architecture"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 814
    move-object/from16 v7, v25

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 815
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 817
    iget-object v6, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$20;

    invoke-direct {v5, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$20;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/16 v1, 0xd

    const v2, -0xdd3aa2

    const v3, -0xea7fc3

    const-string v4, "App Updates"

    const-string v22, "Check for new releases & auto-update"

    move-object/from16 v0, p0

    move-object/from16 v24, v5

    move-object/from16 v5, v22

    move-object/from16 v22, v6

    move/from16 v6, v23

    move-object/from16 v27, v7

    move-object/from16 v7, v22

    move-object/from16 v22, v8

    move-object/from16 v8, v24

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 821
    const-string v0, "app updates github release version"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 822
    move-object/from16 v7, v27

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 823
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 825
    iget-object v6, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$21;

    invoke-direct {v5, v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$21;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0x25

    const v2, -0xa61f5

    const v3, -0x2688fa

    const-string v4, "Feedback & Bug Report"

    const-string v23, "Report bugs, send feedback & feature requests"

    const/16 v24, 0x1

    move-object/from16 v0, p0

    move-object/from16 v25, v5

    move-object/from16 v5, v23

    move-object/from16 v23, v6

    move/from16 v6, v24

    move-object/from16 v28, v7

    move-object/from16 v7, v23

    move-object/from16 v23, v8

    move-object/from16 v8, v25

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 829
    const-string v0, "feedback bug report log feature request issue github support"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 830
    move-object/from16 v7, v28

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 831
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 833
    iget-object v6, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$22;

    invoke-direct {v5, v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$22;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xe

    const v2, -0x83c513

    const v3, -0xa4de4a

    const-string v4, "Advanced"

    const-string v24, "Screen Refresh Rate, System Intensity & Assistive"

    const/16 v25, 0x1

    move-object/from16 v0, p0

    move-object/from16 v27, v5

    move-object/from16 v5, v24

    move-object/from16 v24, v6

    move/from16 v6, v25

    move-object/from16 v29, v7

    move-object/from16 v7, v24

    move-object/from16 v24, v8

    move-object/from16 v8, v27

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 837
    const-string v0, "advanced screen refresh rate 60hz 90hz 120hz vrr system intensity liquid glass blur assistive s-button"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 838
    move-object/from16 v7, v29

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 840
    const-string v0, "BETA TESTING"

    iget-object v1, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v6

    .line 841
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 842
    iget-object v4, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsController$23;

    invoke-direct {v3, v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$23;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xf

    const v2, -0xf9492c

    const v9, -0xfd7b39

    const-string v25, "Beta Testing"

    const-string v27, "Experimental beta features & early previews"

    const/16 v28, 0x1

    move-object/from16 v0, p0

    move-object/from16 v29, v3

    move v3, v9

    move-object v9, v4

    move-object/from16 v4, v25

    move-object/from16 v30, v5

    move-object/from16 v5, v27

    move-object/from16 v31, v6

    move/from16 v6, v28

    move-object/from16 v32, v7

    move-object v7, v9

    move-object/from16 v25, v8

    move-object/from16 v8, v29

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 846
    const-string v0, "beta testing experimental preview"

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 847
    move-object/from16 v8, v30

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 849
    invoke-virtual {v14, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 850
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 851
    move-object/from16 v7, v26

    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 852
    move-object/from16 v6, v32

    invoke-virtual {v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 853
    move-object/from16 v5, v31

    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 856
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$24;

    move-object v0, v4

    move-object/from16 v1, p0

    move-object v2, v12

    move-object v3, v10

    move-object v12, v4

    move-object/from16 v4, v19

    move-object/from16 v19, v5

    move-object/from16 v5, v20

    move-object v10, v6

    move-object/from16 v6, v21

    move-object/from16 v20, v8

    move-object v8, v10

    move-object/from16 v21, v9

    move-object/from16 v9, v22

    move-object/from16 v10, v23

    move-object/from16 v33, v11

    move-object/from16 v11, v24

    move-object/from16 v34, v12

    move-object/from16 v12, v25

    move-object/from16 v35, v13

    move-object/from16 v13, v19

    move-object/from16 v37, v14

    move-object/from16 v36, v16

    move-object/from16 v14, v20

    move-object/from16 v15, v21

    invoke-direct/range {v0 .. v15}, Lcom/reactnativecommunity/webview/NMSettingsController$24;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    move-object/from16 v1, v34

    move-object/from16 v0, v35

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 867
    move-object/from16 v0, v33

    move-object/from16 v1, v37

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 868
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v36

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 869
    return-object v2
.end method

.method private buildSystemIntensityPage(Landroid/content/Context;)Landroid/view/View;
    .locals 20

    .line 1274
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1275
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1276
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$42;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$42;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "System Intensity"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1280
    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1281
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1282
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1283
    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1284
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1285
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v14, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1287
    const-string v0, "VISUAL MATERIAL CONTROLS"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1288
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v15

    .line 1290
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v8, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    .line 1291
    const-string v0, "Off \u2022 Disabled while Liquid Glass is On"

    const-string v1, "%"

    const-string v2, "px \u2022 Opacity "

    const-string v3, "Blur "

    if-eqz v8, :cond_0

    move-object v5, v0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v5, v5, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->blurPx:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v5, v5, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->transPct:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .line 1292
    :goto_0
    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockBlurPx:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockTransPct:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object/from16 v16, v0

    .line 1293
    if-eqz v8, :cond_3

    .line 1294
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1295
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "Entire system"

    goto :goto_2

    :cond_2
    const-string v1, "Selected elements"

    :goto_2
    iget-object v2, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgSize:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDepth:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 1294
    const-string v2, "%s \u2022 Size %d \u2022 Depth %.2f"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v0

    goto :goto_3

    .line 1296
    :cond_3
    const-string v0, "Off"

    move-object/from16 v17, v0

    .line 1298
    :goto_3
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$43;

    invoke-direct {v6, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$43;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0x15

    const v2, -0xf5993e

    const v3, -0xfd7b39

    const-string v4, "Transparent Blur"

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v19, v6

    move/from16 v6, v18

    move/from16 v18, v8

    move-object/from16 v8, v19

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1302
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$44;

    invoke-direct {v6, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$44;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xa

    const v2, -0x13e2b2

    const v3, -0x41edc4

    const-string v4, "Home Floating Bar"

    const/16 v19, 0x1

    move-object/from16 v5, v16

    move-object/from16 v16, v6

    move/from16 v6, v19

    move-object v13, v8

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1306
    if-eqz v18, :cond_4

    .line 1307
    invoke-direct {v9, v13}, Lcom/reactnativecommunity/webview/NMSettingsController;->tintSubtitleAmber(Landroid/widget/LinearLayout;)V

    .line 1308
    invoke-direct {v9, v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->tintSubtitleAmber(Landroid/widget/LinearLayout;)V

    .line 1311
    :cond_4
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$45;

    invoke-direct {v6, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$45;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xc

    const v2, -0xc74208

    const v3, -0x9c990f

    const-string v4, "Liquid Glass"

    const/4 v10, 0x1

    move-object/from16 v0, p0

    move-object/from16 v5, v17

    move-object/from16 v16, v6

    move v6, v10

    move-object v10, v8

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1316
    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1317
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v15, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1318
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1319
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v15, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1320
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1321
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1323
    invoke-virtual {v12, v14}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1324
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1325
    return-object v11
.end method

.method private buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;
    .locals 6

    .line 2070
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2071
    const v1, 0x3f79999a    # 0.975f

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 2072
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2073
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2074
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2075
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 2076
    invoke-virtual {v0, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2078
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2079
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2080
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2081
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2082
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2083
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2084
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2085
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2087
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2088
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2089
    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2090
    iget-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p3, p3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2091
    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p1, p3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, v2, p1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2092
    invoke-virtual {v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2093
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2094
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2095
    new-instance p1, Lcom/reactnativecommunity/webview/NMSettingsController$75;

    invoke-direct {p1, p0, p4}, Lcom/reactnativecommunity/webview/NMSettingsController$75;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2098
    return-object v0
.end method

.method public static closeIfOpen()V
    .locals 2

    .line 117
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 118
    :cond_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$3;

    invoke-direct {v1}, Lcom/reactnativecommunity/webview/NMSettingsController$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 124
    return-void

    .line 117
    :cond_1
    :goto_0
    return-void
.end method

.method private computeDownloadsSummary()Ljava/lang/String;
    .locals 7

    .line 874
    :try_start_0
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->getDownloadsJson()Ljava/lang/String;

    move-result-object v0

    .line 875
    new-instance v1, Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "{}"

    :goto_0
    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 876
    const-string v0, "items"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 877
    nop

    .line 878
    nop

    .line 879
    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 880
    move v2, v1

    move v3, v2

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_5

    .line 881
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 882
    if-nez v4, :cond_1

    goto :goto_2

    .line 883
    :cond_1
    const-string v5, "status"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 884
    const-string v5, "completed"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 885
    :cond_2
    const-string v5, "downloading"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "queued"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "pending"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 880
    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    move v1, v2

    goto :goto_3

    .line 879
    :cond_6
    move v3, v1

    .line 888
    :goto_3
    if-lez v1, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " downloading \u2022 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " offline"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 889
    :cond_7
    if-lez v3, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " downloaded for offline play"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 890
    :catchall_0
    move-exception v0

    :cond_8
    nop

    .line 891
    const-string v0, "Offline movies & series"

    return-object v0
.end method

.method private detachImmediate()V
    .locals 2

    .line 371
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    .line 372
    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    .line 374
    :try_start_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 375
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 377
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    .line 378
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    .line 379
    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    .line 380
    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    .line 381
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 382
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 383
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 384
    return-void
.end method

.method private filterCard(Landroid/view/View;Landroid/widget/LinearLayout;[Landroid/view/View;Ljava/lang/String;)V
    .locals 8

    .line 895
    nop

    .line 896
    array-length v0, p3

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    const/16 v4, 0x8

    if-ge v2, v0, :cond_4

    aget-object v5, p3, v2

    .line 897
    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 898
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v6, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    move v6, v1

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v6, 0x1

    .line 899
    :goto_2
    if-eqz v6, :cond_2

    move v4, v1

    :cond_2
    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    .line 900
    if-eqz v6, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 896
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 902
    :cond_4
    if-lez v3, :cond_5

    move p3, v1

    goto :goto_3

    :cond_5
    move p3, v4

    :goto_3
    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    .line 903
    if-lez v3, :cond_6

    goto :goto_4

    :cond_6
    move v1, v4

    :goto_4
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 904
    return-void
.end method

.method public static handleBackIfOpen()Z
    .locals 2

    .line 106
    invoke-static {}, Lcom/reactnativecommunity/webview/NMSettingsController;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 107
    :cond_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$2;

    invoke-direct {v1}, Lcom/reactnativecommunity/webview/NMSettingsController$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 113
    const/4 v0, 0x1

    return v0
.end method

.method private handleBackInternal()V
    .locals 2

    .line 208
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 209
    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 210
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    .line 211
    return-void

    .line 213
    :cond_1
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    .line 214
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->popPage()V

    goto :goto_0

    .line 216
    :cond_2
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->closeAll()V

    .line 218
    :goto_0
    return-void

    .line 208
    :cond_3
    :goto_1
    return-void
.end method

.method private hideDropdown()V
    .locals 4

    .line 684
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activeDropdownBox:Landroid/widget/LinearLayout;

    .line 685
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activeDropdownBox:Landroid/widget/LinearLayout;

    .line 686
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    if-nez v1, :cond_0

    return-void

    .line 687
    :cond_0
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    .line 688
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    .line 689
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 690
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v2, 0x3f666666    # 0.9f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x8c

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 691
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$13;

    invoke-direct {v2, p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController$13;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/FrameLayout;)V

    .line 692
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 699
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 700
    goto :goto_0

    .line 701
    :cond_1
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 702
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 704
    :goto_0
    return-void
.end method

.method public static isOpen()Z
    .locals 1

    .line 102
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isSystemDark(Landroid/content/Context;)Z
    .locals 2

    .line 2183
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 2184
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    .line 2185
    const/16 v1, 0x10

    if-eq p0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private makeSliderLabelRow(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .locals 4

    .line 2134
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2135
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2136
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2137
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2138
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2139
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p1, p1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2140
    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2141
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2142
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2143
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2144
    return-object v0
.end method

.method public static declared-synchronized open(Landroid/app/Activity;)V
    .locals 2

    const-class v0, Lcom/reactnativecommunity/webview/NMSettingsController;

    monitor-enter v0

    .line 84
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->open(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    monitor-exit v0

    return-void

    .line 83
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized open(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcom/reactnativecommunity/webview/NMSettingsController;

    monitor-enter v0

    .line 88
    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 89
    :cond_0
    sget-object v1, Lcom/reactnativecommunity/webview/NMSettingsController;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$1;

    invoke-direct {v2, p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    monitor-exit v0

    return-void

    .line 87
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 88
    :cond_1
    :goto_0
    monitor-exit v0

    return-void
.end method

.method private rebuildPageById(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 419
    const-string v0, "library"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildLibraryHub(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 420
    :cond_0
    const-string v0, "history"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildHistoryPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 421
    :cond_1
    const-string v0, "likes"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildMediaGridPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 422
    :cond_2
    const-string v0, "saved"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0, v2}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildMediaGridPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 423
    :cond_3
    const-string v0, "downloads"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildDownloadsPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 424
    :cond_4
    const-string v0, "dl_settings"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildDownloadSettingsPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 425
    :cond_5
    const-string v0, "app_hub"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearanceHub(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 426
    :cond_6
    const-string v0, "appearance"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearancePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 427
    :cond_7
    const-string v0, "quality"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildQualityPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 428
    :cond_8
    const-string v0, "info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildAppInfoPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 429
    :cond_9
    const-string v0, "updates"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildAppUpdatesPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 430
    :cond_a
    const-string v0, "feedback"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildFeedbackReportPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 431
    :cond_b
    const-string v0, "advanced"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAdvancedPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 432
    :cond_c
    const-string v0, "refresh_rate"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRefreshRatePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 433
    :cond_d
    const-string v0, "sys_intensity"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildSystemIntensityPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 434
    :cond_e
    const-string v0, "si_blur"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {p0, p1, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBlurIntensityPage(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 435
    :cond_f
    const-string v0, "si_dock"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-direct {p0, p1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBlurIntensityPage(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 436
    :cond_10
    const-string v0, "si_liquid"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 437
    :cond_11
    const-string v0, "assistive"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAssistivePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 438
    :cond_12
    const-string v0, "beta"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_13

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBetaPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 439
    :cond_13
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRootSettingsPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private static resolvePalette(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;
    .locals 3

    .line 2177
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->isSystemDark(Landroid/content/Context;)Z

    move-result p0

    .line 2178
    iget-boolean v0, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v2

    goto :goto_0

    :cond_1
    const-string p0, "light"

    iget-object v0, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 2179
    :goto_0
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    if-nez p0, :cond_2

    iget-boolean p1, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->amoled:Z

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    invoke-direct {v0, p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;-><init>(ZZ)V

    return-object v0
.end method

.method private static resolveTopInset(Landroid/app/Activity;)I
    .locals 4

    .line 2189
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2191
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 2192
    if-eqz v0, :cond_0

    .line 2193
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2194
    if-lez v0, :cond_0

    return v0

    .line 2196
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 2198
    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 2199
    :goto_0
    if-lez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 2200
    :cond_3
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {p0, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private showInternal(Ljava/lang/String;)V
    .locals 9

    .line 127
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 128
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 129
    :cond_0
    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 130
    if-nez v1, :cond_1

    return-void

    .line 132
    :cond_1
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->load(Landroid/content/Context;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v2

    iput-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    .line 133
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    invoke-static {v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolvePalette(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    move-result-object v2

    iput-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    .line 134
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolveTopInset(Landroid/app/Activity;)I

    move-result v2

    iput v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    .line 136
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 137
    iget-boolean v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-eqz v2, :cond_2

    return-void

    .line 138
    :cond_2
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 141
    :cond_3
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    .line 142
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 143
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 144
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 145
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 146
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v2, v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 147
    nop

    .line 148
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {v0, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 151
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    .line 152
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    .line 156
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 157
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$4;

    invoke-direct {v6, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$4;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 164
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 165
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 167
    invoke-direct {p0, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRootSettingsPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object v5

    .line 168
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v2, v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 169
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    const-string v6, "root"

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    const/4 v6, 0x0

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 175
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    iput-boolean v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    .line 179
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    .line 180
    const-string v1, "try{window.__NM_SETTINGS_OPEN__=true;}catch(e){}"

    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->pushJsToWebView(Ljava/lang/String;)V

    .line 182
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setTranslationX(F)V

    .line 183
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const v2, 0x3f7851ec    # 0.97f

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 184
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v6}, Landroid/widget/FrameLayout;->setLayerType(ILandroid/graphics/Paint;)V

    .line 185
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 186
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 187
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 188
    const-wide/16 v2, 0x140

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    sget-object v2, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 189
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$5;

    invoke-direct {v2, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$5;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    .line 190
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 196
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 198
    const-string v1, "updates"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 199
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, p1, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildAppUpdatesPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->pushPage(Ljava/lang/String;Landroid/view/View;)V

    goto :goto_0

    .line 200
    :cond_4
    const-string v1, "downloads"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 201
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, p1, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildDownloadsPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->pushPage(Ljava/lang/String;Landroid/view/View;)V

    goto :goto_0

    .line 203
    :cond_5
    const/16 p1, 0x5a

    invoke-static {v5, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->triggerBodyStagger(Landroid/view/View;I)V

    .line 205
    :goto_0
    return-void

    .line 128
    :cond_6
    :goto_1
    return-void
.end method

.method private tintSubtitleAmber(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 2167
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 2168
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2169
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_0

    .line 2170
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2171
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/widget/TextView;

    const v2, -0xa61f5

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2167
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2174
    :cond_1
    return-void
.end method

.method private static triggerBodyStagger(Landroid/view/View;I)V
    .locals 5

    .line 707
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 708
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 709
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 710
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 711
    instance-of v3, v2, Landroid/widget/ScrollView;

    if-eqz v3, :cond_2

    move-object v3, v2

    check-cast v3, Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v4

    if-lez v4, :cond_2

    .line 712
    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    .line 713
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 714
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->playStaggeredEntrance(Landroid/view/ViewGroup;I)V

    .line 716
    :cond_1
    return-void

    .line 718
    :cond_2
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    instance-of v3, v2, Landroid/widget/EditText;

    if-nez v3, :cond_3

    .line 719
    invoke-static {v2, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->triggerBodyStagger(Landroid/view/View;I)V

    .line 709
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 722
    :cond_4
    return-void
.end method


# virtual methods
.method public addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V
    .locals 4

    .line 626
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 627
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 628
    iget p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 629
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3f333333    # 0.7f

    invoke-static {v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {p2, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 630
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 631
    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 632
    invoke-virtual {p1, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    return-void
.end method

.method public buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 16

    .line 450
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p5

    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    .line 451
    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 453
    :goto_0
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 454
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 455
    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 456
    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v4, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 457
    iget v10, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    add-int/2addr v10, v12

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v5, v9, v10, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 460
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 461
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 462
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 463
    iget-object v10, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v10, v10, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v11, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v11, v11, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    const/high16 v12, 0x41b80000    # 23.0f

    invoke-static {v4, v10, v11, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 464
    if-eqz v1, :cond_1

    const/high16 v10, 0x41600000    # 14.0f

    goto :goto_1

    :cond_1
    const/high16 v10, 0x41400000    # 12.0f

    :goto_1
    invoke-static {v4, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 465
    const/high16 v11, 0x41100000    # 9.0f

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v4, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v9, v10, v12, v8, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 467
    const/4 v8, 0x2

    const/4 v10, 0x1

    if-eqz v1, :cond_2

    move v12, v10

    goto :goto_2

    :cond_2
    move v12, v8

    .line 468
    :goto_2
    new-instance v13, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    iget-object v14, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v14, v14, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-direct {v13, v4, v12, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    .line 469
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41a00000    # 20.0f

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v12, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 470
    if-eqz v1, :cond_3

    const/high16 v11, 0x41100000    # 9.0f

    goto :goto_3

    :cond_3
    const/high16 v11, 0x41000000    # 8.0f

    :goto_3
    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 471
    invoke-virtual {v9, v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 473
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 474
    move-object/from16 v12, p1

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 475
    if-eqz v1, :cond_4

    move v12, v14

    goto :goto_4

    :cond_4
    const/high16 v12, 0x41980000    # 19.0f

    :goto_4
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 476
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 477
    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 478
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 479
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 480
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 482
    const v11, 0x3f70a3d7    # 0.94f

    invoke-static {v9, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 483
    new-instance v11, Lcom/reactnativecommunity/webview/NMSettingsController$11;

    invoke-direct {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController$11;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Z)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 492
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42300000    # 44.0f

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, -0x2

    invoke-direct {v1, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 493
    invoke-virtual {v5, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 496
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    const/4 v9, 0x4

    const/high16 v12, 0x41b00000    # 22.0f

    const/16 v15, 0x11

    const v13, 0x3f6147ae    # 0.88f

    if-eq v2, v10, :cond_9

    if-ne v2, v9, :cond_5

    goto :goto_8

    .line 523
    :cond_5
    const/4 v6, 0x3

    if-eq v2, v8, :cond_7

    if-ne v2, v6, :cond_6

    goto :goto_6

    :cond_6
    :goto_5
    goto/16 :goto_b

    .line 524
    :cond_7
    :goto_6
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 525
    invoke-static {v7, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 526
    iget-object v8, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v8, v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v9, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v9, v9, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    invoke-static {v4, v8, v9, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 527
    if-ne v2, v6, :cond_8

    .line 528
    const/4 v1, 0x6

    goto :goto_7

    .line 529
    :cond_8
    const/4 v1, 0x5

    .line 530
    :goto_7
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-direct {v2, v4, v1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 531
    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v1, v6, v8, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 530
    invoke-virtual {v7, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    invoke-virtual {v7, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 533
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_b

    .line 500
    :cond_9
    :goto_8
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 501
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 502
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 503
    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v7, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v7, v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    invoke-static {v4, v6, v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 505
    if-ne v2, v10, :cond_a

    .line 506
    goto :goto_9

    .line 507
    :cond_a
    const/4 v9, 0x7

    .line 508
    :goto_9
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 509
    invoke-static {v6, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 510
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-direct {v7, v4, v9, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 511
    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v9, v12, v1, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 510
    invoke-virtual {v6, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    if-ne v2, v10, :cond_b

    move-object/from16 v1, p4

    goto :goto_a

    :cond_b
    move-object/from16 v1, p6

    :goto_a
    invoke-virtual {v6, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 513
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42380000    # 46.0f

    invoke-static {v4, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v1, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 516
    invoke-static {v1, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 517
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    const/4 v7, 0x5

    invoke-direct {v2, v4, v7, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 518
    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v6, v7, v9, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 517
    invoke-virtual {v1, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 520
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42280000    # 42.0f

    invoke-static {v4, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_5

    .line 536
    :goto_b
    return-object v5
.end method

.method public closeAll()V
    .locals 4

    .line 345
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 346
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    .line 347
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    .line 349
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 350
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    .line 351
    if-gtz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 353
    :cond_1
    const-string v0, "try{window.__NM_SETTINGS_OPEN__=false;window.__NM_SETTINGS_SUBPAGE_OPEN__=false;if(window.__NM_SYNC_DOCK__)window.__NM_SYNC_DOCK__(window.__NM_LAST_ROUTE_IDX__||0);}catch(e){}"

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->pushJsToWebView(Ljava/lang/String;)V

    .line 355
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->setLayerType(ILandroid/graphics/Paint;)V

    .line 356
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    int-to-float v1, v1

    .line 357
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 358
    const v1, 0x3f733333    # 0.95f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 359
    const-wide/16 v1, 0x140

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 360
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$10;

    invoke-direct {v1, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$10;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    .line 361
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 367
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 368
    return-void

    .line 345
    :cond_2
    :goto_0
    return-void
.end method

.method public createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;
    .locals 4

    .line 541
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 542
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 543
    :goto_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 544
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 545
    iget v2, p1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardFill:I

    iget p1, p1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardStroke:I

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v0, v2, p1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 546
    return-object v1
.end method

.method public createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .locals 16

    .line 567
    move-object/from16 v0, p0

    move-object/from16 v1, p5

    move-object/from16 v2, p7

    move-object/from16 v3, p8

    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    .line 568
    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 570
    :goto_0
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 571
    const v6, 0x3f79999a    # 0.975f

    invoke-static {v5, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 572
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 573
    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 574
    const/16 v8, 0x10

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 575
    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v4, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 576
    const/high16 v10, 0x41600000    # 14.0f

    invoke-static {v4, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 577
    invoke-virtual {v5, v9, v11, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 579
    new-instance v9, Landroid/widget/FrameLayout;

    invoke-direct {v9, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 580
    invoke-static/range {p2 .. p3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeCircleGradient(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 581
    new-instance v11, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    const/4 v12, -0x1

    move/from16 v13, p1

    invoke-direct {v11, v4, v13, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    .line 582
    const/high16 v13, 0x41980000    # 19.0f

    invoke-static {v4, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v4, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    const/16 v15, 0x11

    invoke-direct {v12, v14, v13, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 581
    invoke-virtual {v9, v11, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 583
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42200000    # 40.0f

    invoke-static {v4, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v4, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 586
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 587
    iget v11, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v9, v11}, Landroid/view/View;->setBackgroundColor(I)V

    .line 588
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v4, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v6, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v11, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 589
    const/high16 v13, 0x41400000    # 12.0f

    invoke-static {v4, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-static {v4, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v11, v13, v7, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 590
    invoke-virtual {v5, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 592
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 593
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 595
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 596
    move-object/from16 v10, p4

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 597
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 598
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 599
    iget v8, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 600
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 602
    if-eqz v1, :cond_1

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    .line 603
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 604
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 605
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 606
    iget v1, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 607
    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v4, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v6, v7, v1, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 608
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 611
    :cond_1
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v1, v7, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 613
    if-eqz p6, :cond_2

    .line 614
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    const/4 v6, 0x3

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    invoke-direct {v1, v4, v6, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    .line 615
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 618
    :cond_2
    if-eqz v3, :cond_3

    .line 619
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 621
    :cond_3
    return-object v5
.end method

.method public createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;
    .locals 4

    .line 551
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 552
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 553
    :goto_0
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 554
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 555
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 556
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 557
    const p1, 0x3da3d70a    # 0.08f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 558
    iget p1, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 559
    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {v0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v1, p2, v2, v3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 560
    return-object v1
.end method

.method public popPage()V
    .locals 9

    .line 278
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    .line 279
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_7

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .line 284
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 285
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 286
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 288
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .line 289
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 290
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 291
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    .line 292
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    .line 293
    if-gtz v5, :cond_1

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 294
    :cond_1
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_0

    :cond_2
    const/16 v6, 0x960

    .line 296
    :goto_0
    const/4 v7, 0x0

    if-eqz v4, :cond_5

    const-string v8, "advanced"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "sys_intensity"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 297
    const-string v8, "app_hub"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "library"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "downloads"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 298
    :cond_3
    invoke-direct {p0, v4, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->rebuildPageById(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 299
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v4, v5, v6, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 300
    neg-int v4, v5

    int-to-float v4, v4

    const v6, 0x3e75c28f    # 0.24f

    mul-float/2addr v4, v6

    invoke-virtual {v1, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 301
    const v4, 0x3f2e147b    # 0.68f

    invoke-virtual {v1, v4}, Landroid/view/View;->setAlpha(F)V

    .line 302
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 303
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 304
    if-ltz v4, :cond_4

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V

    goto :goto_1

    .line 305
    :cond_4
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V

    .line 306
    :goto_1
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v3, v0, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 307
    move-object v3, v1

    .line 309
    :cond_5
    nop

    .line 310
    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 311
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 312
    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 314
    :cond_6
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {v3, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 315
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 316
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 317
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 318
    const-wide/16 v6, 0x140

    invoke-virtual {v4, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    sget-object v8, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 319
    invoke-virtual {v4, v8}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$8;

    invoke-direct {v8, p0, v3}, Lcom/reactnativecommunity/webview/NMSettingsController$8;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;)V

    .line 320
    invoke-virtual {v4, v8}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 326
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 328
    invoke-virtual {v2, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 329
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    int-to-float v1, v5

    .line 330
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 331
    invoke-virtual {v0, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 332
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$9;

    invoke-direct {v1, p0, v2}, Lcom/reactnativecommunity/webview/NMSettingsController$9;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;)V

    .line 333
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 340
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 341
    return-void

    .line 280
    :cond_7
    :goto_2
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->closeAll()V

    .line 281
    return-void
.end method

.method public pushPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 8

    .line 222
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 223
    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_5

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 224
    :cond_0
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    .line 226
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 227
    :goto_0
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 231
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    .line 232
    if-gtz v3, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 233
    :cond_2
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 235
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v3, v4, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 236
    int-to-float v0, v3

    invoke-virtual {p2, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 237
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 238
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    const/4 v0, 0x2

    invoke-virtual {p2, v0, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 242
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 243
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 244
    const-wide/16 v5, 0x140

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    sget-object v7, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 245
    invoke-virtual {v4, v7}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsController$6;

    invoke-direct {v7, p0, p2}, Lcom/reactnativecommunity/webview/NMSettingsController$6;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;)V

    .line 246
    invoke-virtual {v4, v7}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 252
    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 253
    const-string v4, "si_liquid"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 254
    const/16 p1, 0x3c

    invoke-static {p2, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->triggerBodyStagger(Landroid/view/View;I)V

    .line 257
    :cond_3
    if-eqz v1, :cond_4

    .line 258
    neg-int p1, v3

    int-to-float p1, p1

    const p2, 0x3e75c28f    # 0.24f

    mul-float/2addr p1, p2

    .line 259
    invoke-virtual {v1, v0, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 260
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 261
    invoke-virtual {p2, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 262
    const p2, 0x3f2e147b    # 0.68f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 263
    invoke-virtual {p1, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p2, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 264
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lcom/reactnativecommunity/webview/NMSettingsController$7;

    invoke-direct {p2, p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController$7;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;)V

    .line 265
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 272
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 274
    :cond_4
    return-void

    .line 223
    :cond_5
    :goto_1
    return-void
.end method

.method public refreshAllTheme()V
    .locals 9

    .line 388
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 389
    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 390
    :cond_0
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolvePalette(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    move-result-object v1

    iput-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    .line 391
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 392
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 393
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v1, v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 396
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 397
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 398
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 399
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 400
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 401
    const/4 v4, 0x0

    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 402
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 403
    invoke-direct {p0, v0, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->rebuildPageById(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 404
    iget-object v7, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v1, v2, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 405
    iget-object v7, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 406
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 407
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    const/4 v7, 0x0

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 408
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_1

    .line 411
    neg-int v5, v1

    int-to-float v5, v5

    const v7, 0x3e75c28f    # 0.24f

    mul-float/2addr v5, v7

    invoke-virtual {v6, v5}, Landroid/view/View;->setTranslationX(F)V

    .line 412
    const v5, 0x3f2e147b    # 0.68f

    invoke-virtual {v6, v5}, Landroid/view/View;->setAlpha(F)V

    .line 413
    const/4 v5, 0x4

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    .line 401
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 416
    :cond_2
    return-void

    .line 389
    :cond_3
    :goto_1
    return-void
.end method

.method public showDropdown(Landroid/view/View;[Ljava/lang/String;[Ljava/lang/Runnable;)V
    .locals 9

    .line 637
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    array-length p1, p2

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 638
    :cond_0
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 639
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 641
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 642
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 643
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dropdownFill:I

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p1, v2, v3, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 644
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p1, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 645
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 646
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p1, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 648
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, p2

    const/high16 v5, 0x41800000    # 16.0f

    if-ge v3, v4, :cond_2

    .line 649
    nop

    .line 650
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 651
    const v6, 0x3f75c28f    # 0.96f

    invoke-static {v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 652
    aget-object v6, p2, v3

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 653
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 654
    const/high16 v6, 0x41680000    # 14.5f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 655
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 656
    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-static {p1, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v5, v7, v8, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 657
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$12;

    invoke-direct {v5, p0, p3, v3}, Lcom/reactnativecommunity/webview/NMSettingsController$12;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;[Ljava/lang/Runnable;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 664
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 665
    array-length v4, p2

    sub-int/2addr v4, v1

    if-ge v3, v4, :cond_1

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v0, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 648
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 668
    :cond_2
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const p3, 0x800035

    const/4 v1, -0x2

    invoke-direct {p2, v1, v1, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 669
    iget p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    const/high16 v1, 0x42780000    # 62.0f

    invoke-static {p1, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr p3, v1

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 670
    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 671
    iget-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {p3, v0, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 672
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 673
    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activeDropdownBox:Landroid/widget/LinearLayout;

    .line 674
    const/high16 p2, 0x43340000    # 180.0f

    invoke-static {p1, p2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setPivotX(F)V

    .line 675
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setPivotY(F)V

    .line 676
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 677
    const p1, 0x3f6147ae    # 0.88f

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 678
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 679
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 p2, 0xdc

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/OvershootInterpolator;

    const p3, 0x3f8ccccd    # 1.1f

    invoke-direct {p2, p3}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 680
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 681
    return-void

    .line 637
    :cond_3
    :goto_1
    return-void
.end method
