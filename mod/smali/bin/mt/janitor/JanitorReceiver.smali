.class public Lbin/mt/janitor/JanitorReceiver;
.super Landroid/content/BroadcastReceiver;
.source "JanitorReceiver.smali"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7
    # p0 = v6, p1 = v7 ctx, p2 = v8 intent
    # v0 pending result, v1 app ctx, v2 worker, v3/v4 consts

    const/4 v0, 0x0

    :try_start_0
    const-string v3, "Janitor: receiver"

    invoke-static {v3, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lbin/mt/janitor/Worker;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-direct {v2, v1, v3, v4, v0}, Lbin/mt/janitor/Worker;-><init>(Landroid/content/Context;ZZLandroid/content/BroadcastReceiver$PendingResult;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v3

    if-eqz v0, :cond_no_pr

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    :cond_no_pr
    return-void
.end method
