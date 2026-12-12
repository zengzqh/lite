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
# v9: delete the stale 24MB origin.apk signature-killer copy from the app
# data dir (left over from v8 or the original MT mod; no longer used since
# the origin.apk asset is not shipped anymore).
# p0 = ShellApplication (an Application, therefore a Context).
.method public static LB(Landroid/app/Application;)V
    .registers 4
    # p0 = v3; v0 file, v1 file, v2 name

    :try_start_0
    invoke-static {p0}, Lbin/mt/janitor/Region;->LB(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const-string v2, "origin.apk"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    invoke-static {p0}, Lbin/mt/janitor/ChooseStarter;->LB(Landroid/app/Application;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method
