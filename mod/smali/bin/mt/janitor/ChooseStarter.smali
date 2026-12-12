.class public Lbin/mt/janitor/ChooseStarter;
.super Ljava/lang/Object;
.source "ChooseStarter.smali"

# v8: shows the region chooser over the splash screen.
# v11 FIX: the two .implements lines below are MANDATORY - this object is
# passed as Application$ActivityLifecycleCallbacks and as Runnable (postDelayed).
# Without them the dex verifier rejects Boot -> VerifyError at startup -> crash
# (the v8/v9/v10 bug).
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Ljava/lang/Runnable;
# LB() registers this object (main process only); on the FIRST activity
# resume (the splash), it posts run() 600ms later, which starts
# ChooserActivity on top of whatever is showing.


# static fields
.field private static sApp:Landroid/app/Application;
.field private static sFired:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# Register lifecycle callbacks - main process only.
.method public static LB(Landroid/app/Application;)V
    .registers 8
    # p0 = v7; v0 cls, v1 method name, v2 method, v3 empty Class[], v4 null, v5 pname, v6 bool

    :try_start_0
    # ---- main-process gate: ActivityThread.currentProcessName() == packageName ----
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentProcessName"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_main

    invoke-virtual {p0}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_notmain

    :cond_main
    sput-object p0, Lbin/mt/janitor/ChooseStarter;->sApp:Landroid/app/Application;

    new-instance v6, Lbin/mt/janitor/ChooseStarter;

    invoke-direct {v6}, Lbin/mt/janitor/ChooseStarter;-><init>()V

    invoke-virtual {p0, v6}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_notmain
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

# First activity resume (splash) -> queue the chooser over it.
# v11 FIX: .registers must be 8 (was 6) - const-wide/16 v4 spans v4+v5 which
# collided with the p0/p1 parameter slots at .registers 6.
.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 8
    # p0 = v6, p1 = v7; v0 flag/class, v1 str, v2 bool, v3 handler, v4/v5 wide

    :try_start_0
    sget-boolean v0, Lbin/mt/janitor/ChooseStarter;->sFired:Z

    if-eqz v0, :cond_go

    return-void

    :cond_go
    invoke-virtual {p1}, Landroid/app/Activity;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "bin.mt.janitor.ChooserActivity"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_start

    return-void

    :cond_start
    const/4 v0, 0x1

    sput-boolean v0, Lbin/mt/janitor/ChooseStarter;->sFired:Z

    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    const-wide/16 v4, 0x258

    invoke-virtual {v3, p0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

# Runnable: launch ChooserActivity over the splash / feed.
.method public run()V
    .registers 5
    # p0 = v4; v0 app, v1 intent, v2 class, v3 flags

    :try_start_0
    sget-object v0, Lbin/mt/janitor/ChooseStarter;->sApp:Landroid/app/Application;

    if-eqz v0, :cond_done

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lbin/mt/janitor/ChooserActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v3, 0x10000000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method
