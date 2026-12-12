.class public Lbin/mt/janitor/Boot;
.super Ljava/lang/Object;
.source "Boot.smali"


# v8: single injection point called at the very start of
# ShellApplication.onCreate (right after super.onCreate).
# Everything here is fully guarded - never crash the host app.

# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# v8: load persisted region + register the splash-chooser trigger.
# p0 = ShellApplication (an Application, therefore a Context).
.method public static LB(Landroid/app/Application;)V
    .registers 2

    :try_start_0
    invoke-static {p0}, Lbin/mt/janitor/Region;->LB(Landroid/content/Context;)V

    invoke-static {p0}, Lbin/mt/janitor/ChooseStarter;->LB(Landroid/app/Application;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method
