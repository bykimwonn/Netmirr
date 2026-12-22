.class Lcom/reactnativecommunity/webview/NMDisplayController$5;
.super Ljava/lang/Object;
.source "NMDisplayController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMDisplayController;->scheduleIdleDrop(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 317
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMDisplayController$5;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 320
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$100()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$100()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMDisplayController$5;->val$activity:Landroid/app/Activity;

    .line 321
    :goto_0
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$200()I

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$300()Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    .line 322
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$400()I

    move-result v1

    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$500()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    .line 324
    :cond_1
    return-void
.end method
