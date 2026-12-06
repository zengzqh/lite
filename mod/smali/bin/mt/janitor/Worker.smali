.class Lbin/mt/janitor/Worker;
.super Ljava/lang/Thread;


# instance fields
.field ctx:Landroid/content/Context;
.field repost:Z
.field reschedAlarm:Z
.field pr:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZZLandroid/content/BroadcastReceiver$PendingResult;)V
    .registers 5
    # p0 = v0, p1 = v1 ctx, p2 = v2 repost, p3 = v3 reschedAlarm, p4 = v4 pr

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    iput-object p1, p0, Lbin/mt/janitor/Worker;->ctx:Landroid/content/Context;

    iput-boolean p2, p0, Lbin/mt/janitor/Worker;->repost:Z

    iput-boolean p3, p0, Lbin/mt/janitor/Worker;->reschedAlarm:Z

    iput-object p4, p0, Lbin/mt/janitor/Worker;->pr:Landroid/content/BroadcastReceiver$PendingResult;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10
    # p0 = v9
    # v0 ctx, v1 handler/bool, v2 worker, v3/v4 consts-or-long, v5 null

    :try_start_0
    iget-object v0, p0, Lbin/mt/janitor/Worker;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lbin/mt/janitor/Janitor;->runClean(Landroid/content/Context;)V

    iget-boolean v1, p0, Lbin/mt/janitor/Worker;->reschedAlarm:Z

    if-eqz v1, :cond_no_alarm

    invoke-static {v0}, Lbin/mt/janitor/Janitor;->scheduleAlarm(Landroid/content/Context;)V

    :cond_no_alarm
    iget-boolean v1, p0, Lbin/mt/janitor/Worker;->repost:Z

    if-eqz v1, :cond_no_repost

    sget-object v1, Lbin/mt/janitor/Janitor;->sHandler:Landroid/os/Handler;

    if-eqz v1, :cond_no_repost

    new-instance v2, Lbin/mt/janitor/Worker;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v2, v0, v3, v4, v5}, Lbin/mt/janitor/Worker;-><init>(Landroid/content/Context;ZZLandroid/content/BroadcastReceiver$PendingResult;)V

    const-wide/32 v3, 600000

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_no_repost
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_finish

    :catch_0
    move-exception v0

    :goto_finish
    iget-object v0, p0, Lbin/mt/janitor/Worker;->pr:Landroid/content/BroadcastReceiver$PendingResult;

    if-eqz v0, :cond_no_pr

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    :cond_no_pr
    return-void
.end method
