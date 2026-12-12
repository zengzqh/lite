.class public Lbin/mt/janitor/Janitor;
.super Ljava/lang/Object;


# static fields
.field private static sHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# Entry point called from JanitorApplication.onCreate().
# Fully guarded: never crash the host app.
.method public static kick(Landroid/content/Context;)V
    .registers 11
    # p0 = v10
    # v0 app ctx, v1 looper, v2 handler, v3 worker, v4/v5/v6 consts, v7/v8 long

    :try_start_0
    const-string v1, "Janitor: kick"

    invoke-static {v1, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v2, Lbin/mt/janitor/Janitor;->sHandler:Landroid/os/Handler;

    # immediate clean in background thread
    new-instance v3, Lbin/mt/janitor/Worker;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {v3, v0, v4, v5, v6}, Lbin/mt/janitor/Worker;-><init>(Landroid/content/Context;ZZLandroid/content/BroadcastReceiver$PendingResult;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    # periodic in-process re-check every 10 minutes
    new-instance v3, Lbin/mt/janitor/Worker;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct {v3, v0, v4, v5, v6}, Lbin/mt/janitor/Worker;-><init>(Landroid/content/Context;ZZLandroid/content/BroadcastReceiver$PendingResult;)V

    const-wide/32 v7, 600000

    invoke-virtual {v2, v3, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    # schedule the 6h alarm
    invoke-static {v0}, Lbin/mt/janitor/Janitor;->scheduleAlarm(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

# Escalating cleanup of one cache directory:
#   pass1: delete files older than 7 days
#   pass2 (if survivors > 400MB): delete older than 30 min
#   pass3 (if still > 400MB): delete everything
.method private static cleanCacheDir(Ljava/io/File;)V
    .registers 8
    # p0 = v7
    # v0/v1 now, v2/v3 rem-threshold, v4/v5 cap, v6 cmp int

    if-eqz p0, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_done

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 604800000

    invoke-static {p0, v0, v1, v2, v3}, Lbin/mt/janitor/Janitor;->sweep(Ljava/io/File;JJ)J

    move-result-wide v2

    const-wide/32 v4, 419430400

    cmp-long v6, v2, v4

    if-lez v6, :cond_done

    const-wide/32 v2, 1800000

    invoke-static {p0, v0, v1, v2, v3}, Lbin/mt/janitor/Janitor;->sweep(Ljava/io/File;JJ)J

    move-result-wide v2

    cmp-long v6, v2, v4

    if-lez v6, :cond_done

    const-wide/16 v2, -1

    invoke-static {p0, v0, v1, v2, v3}, Lbin/mt/janitor/Janitor;->sweep(Ljava/io/File;JJ)J

    :cond_done
    return-void
.end method

# Log directory cleanup: delete older than 3 days; wipe if still > 50MB.
.method private static cleanLogDir(Ljava/io/File;)V
    .registers 8
    # p0 = v7

    if-eqz p0, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_done

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 259200000

    invoke-static {p0, v0, v1, v2, v3}, Lbin/mt/janitor/Janitor;->sweep(Ljava/io/File;JJ)J

    invoke-static {p0}, Lbin/mt/janitor/Janitor;->sizeOf(Ljava/io/File;)J

    move-result-wide v2

    const-wide/32 v4, 52428800

    cmp-long v6, v2, v4

    if-lez v6, :cond_done

    const-wide/16 v2, 0x0

    invoke-static {p0, v0, v1, v2, v3}, Lbin/mt/janitor/Janitor;->sweep(Ljava/io/File;JJ)J

    :cond_done
    return-void
.end method

# Recursive sweep: delete FILES whose age (now - mtime) > threshold.
# Returns survivor bytes in that subtree.
.method private static sweep(Ljava/io/File;JJ)J
    .registers 14
    # p0 = v9 dir, p1 = v10/v11 now, p3 = v12/v13 threshold
    # v0 kids, v1 i, v2 f, v3/v4 tmp long, v5/v6 survivor, v7 int tmp

    const-wide/16 v5, 0x0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_done

    const/4 v1, 0x0

    :goto_loop
    array-length v7, v0

    if-ge v1, v7, :cond_done

    aget-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_file

    invoke-static {v2, p1, p2, p3, p4}, Lbin/mt/janitor/Janitor;->sweep(Ljava/io/File;JJ)J

    move-result-wide v3

    add-long/2addr v5, v3

    goto :goto_loop

    :cond_file
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    sub-long v3, p1, v3

    cmp-long v7, v3, p3

    if-lez v7, :cond_keep

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v7

    if-eqz v7, :cond_len

    goto :goto_loop

    :cond_len
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    add-long/2addr v5, v3

    goto :goto_loop

    :cond_keep
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    add-long/2addr v5, v3

    goto :goto_loop

    :cond_done
    return-wide v5
.end method

# Recursive size computation in bytes.
.method private static sizeOf(Ljava/io/File;)J
    .registers 10
    # p0 = v9
    # v0 kids, v1 i, v2 f, v3/v4 tmp, v5/v6 total, v7 int tmp

    const-wide/16 v5, 0x0

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_done

    const/4 v1, 0x0

    :goto_loop
    array-length v7, v0

    if-ge v1, v7, :cond_done

    aget-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_file

    invoke-static {v2}, Lbin/mt/janitor/Janitor;->sizeOf(Ljava/io/File;)J

    move-result-wide v3

    add-long/2addr v5, v3

    goto :goto_loop

    :cond_file
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    add-long/2addr v5, v3

    goto :goto_loop

    :cond_done
    return-wide v5
.end method

.method private static isCacheName(Ljava/lang/String;)Z
    .registers 5
    # p0 = v4; v0 lower, v1 result, v2 true, v3 pattern

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const-string v3, "cache"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    const-string v3, "caches"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    const-string v3, "_cache"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    const-string v3, "-cache"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    const-string v3, "temp"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    const-string v3, "tmp"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    const/4 v1, 0x0

    return v1
.end method

.method private static isLogName(Ljava/lang/String;)Z
    .registers 5
    # p0 = v4

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const-string v3, "log"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    const-string v3, "logs"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    const-string v3, "tlog"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    const-string v3, "log2"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    const/4 v1, 0x0

    return v1
.end method

# Scan a "files" root for cache/log sub-directories (depth <= 2).
.method private static scanFilesRoot(Ljava/io/File;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 12
    # p0 = v9 root, p1 = v10 cacheOut, p2 = v11 logOut
    # v0 kids, v1 i, v2 f, v3 name, v4 tmp, v5 kids2, v6 i2, v7 f2, v8 name2

    if-eqz p0, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_done

    const/4 v1, 0x0

    :goto_loop
    array-length v4, v0

    if-ge v1, v4, :cond_done

    aget-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :goto_loop

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lbin/mt/janitor/Janitor;->isCacheName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_log1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_loop

    :cond_log1
    invoke-static {v3}, Lbin/mt/janitor/Janitor;->isLogName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_rec

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_loop

    :cond_rec
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-eqz v5, :goto_loop

    const/4 v6, 0x0

    :goto_loop2
    array-length v4, v5

    if-ge v6, v4, :goto_loop

    aget-object v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :goto_loop2

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lbin/mt/janitor/Janitor;->isCacheName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_log2

    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_loop2

    :cond_log2
    invoke-static {v8}, Lbin/mt/janitor/Janitor;->isLogName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :goto_loop2

    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_loop2

    :cond_done
    return-void
.end method

# Full cleanup pass. Guarded; never throws.
.method public static runClean(Landroid/content/Context;)V
    .registers 16
    # p0 = v15
    # v0/v1 now, v2 file, v3 array, v4 idx, v5 len, v6 caches, v7 logs, v8 idxC, v9 idxL, v10 null

    :try_start_0
    const-string v10, "Janitor: run"

    invoke-static {v10, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Lbin/mt/janitor/Lock;->LB(Landroid/content/Context;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lbin/mt/janitor/Janitor;->cleanCacheDir(Ljava/io/File;)V

    invoke-virtual {p0}, Landroid/content/Context;->getCodeCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lbin/mt/janitor/Janitor;->cleanCacheDir(Ljava/io/File;)V

    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDirs()[Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x0

    :goto_ec
    array-length v5, v3

    if-ge v4, v5, :cond_after_ec

    aget-object v2, v3, v4

    add-int/lit8 v4, v4, 0x1

    invoke-static {v2}, Lbin/mt/janitor/Janitor;->cleanCacheDir(Ljava/io/File;)V

    goto :goto_ec

    :cond_after_ec
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v6, v7}, Lbin/mt/janitor/Janitor;->scanFilesRoot(Ljava/io/File;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    const/4 v10, 0x0

    invoke-virtual {p0, v10}, Landroid/content/Context;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x0

    :goto_ef
    array-length v5, v3

    if-ge v4, v5, :cond_after_ef

    aget-object v2, v3, v4

    add-int/lit8 v4, v4, 0x1

    invoke-static {v2, v6, v7}, Lbin/mt/janitor/Janitor;->scanFilesRoot(Ljava/io/File;Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    goto :goto_ef

    :cond_after_ef
    const/4 v8, 0x0

    :goto_c
    array-length v5, v6

    if-ge v8, v5, :cond_after_c

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    add-int/lit8 v8, v8, 0x1

    invoke-static {v2}, Lbin/mt/janitor/Janitor;->cleanCacheDir(Ljava/io/File;)V

    goto :goto_c

    :cond_after_c
    const/4 v9, 0x0

    :goto_l
    array-length v5, v7

    if-ge v9, v5, :cond_after_l

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    add-int/lit8 v9, v9, 0x1

    invoke-static {v2}, Lbin/mt/janitor/Janitor;->cleanLogDir(Ljava/io/File;)V

    goto :goto_l

    :cond_after_l
    const-string v2, "Janitor: done"

    invoke-static {v2, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v2

    return-void
.end method

# Schedule the self-perpetuating 6-hour alarm.
.method private static scheduleAlarm(Landroid/content/Context;)V
    .registers 12
    # p0 = v11
    # v0 intent, v1 int/class, v2 int, v3 zero, v4 PI, v5 string, v6 AM, v7/v8 time, v9/v10 delta

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lbin/mt/janitor/JanitorReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "bin.mt.janitor.ALARM"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_pre23

    const v1, 0x4000008

    goto :goto_flags

    :cond_pre23
    const v1, 0x8000000

    :goto_flags
    const/4 v3, 0x0

    invoke-static {p0, v3, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    const-string v5, "alarm"

    invoke-virtual {p0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/AlarmManager;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/32 v9, 21600000

    add-long/2addr v7, v9

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_set

    const/4 v1, 0x0

    invoke-virtual {v6, v1, v7, v8, v4}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_done

    :cond_set
    const/4 v1, 0x0

    invoke-virtual {v6, v1, v7, v8, v4}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    :goto_done
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method
