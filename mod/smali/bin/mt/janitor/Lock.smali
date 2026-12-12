.class public Lbin/mt/janitor/Lock;
.super Ljava/lang/Object;
.source "Lock.smali"

# v10: hard storage lock. When the managed cache dirs total >= 175 MB
# (user-requested threshold), wipe them and WRITE-PROTECT the directories
# (chmod r-x) so the app can no longer create cache files - storage growth
# is force-disabled. Once locked, every pass re-asserts the lock and keeps
# the dirs empty. Internal + code + external cache dirs only; app databases
# and files dir are never touched.


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# Entry, called from Janitor.runClean on a background thread.
.method public static LB(Landroid/content/Context;)V
    .registers 12
    # p0 = v11
    # v0 prefs, v1 locked bool, v2 cacheDir, v3 codeCacheDir, v4 extArr/dir,
    # v5 idx, v6 tmp, v7/v8 total, v9/v10 limit, cmp v11? -> use dedicated

    :try_start_0
    const-string v2, "janitor_prefs"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "cache_locked"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getCodeCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDirs()[Ljava/io/File;

    move-result-object v4

    invoke-static {v2}, Lbin/mt/janitor/Lock;->sizeOfJ(Ljava/io/File;)J

    move-result-wide v7

    invoke-static {v3}, Lbin/mt/janitor/Lock;->sizeOfJ(Ljava/io/File;)J

    move-result-wide v5

    add-long/2addr v7, v5

    const/4 v5, 0x0

    :goto_ext
    array-length v6, v4

    if-ge v5, v6, :cond_sized

    aget-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    invoke-static {v6}, Lbin/mt/janitor/Lock;->sizeOfJ(Ljava/io/File;)J

    move-result-wide v9

    add-long/2addr v7, v9

    goto :goto_ext

    :cond_sized
    const-wide/32 v9, 0x0af00000

    cmp-long v6, v7, v9

    if-ltz v6, :cond_maybe

    goto :goto_lock

    :cond_maybe
    if-eqz v1, :cond_none

    :goto_lock
    invoke-static {v2}, Lbin/mt/janitor/Lock;->chmodRW(Ljava/io/File;)V

    invoke-static {v2}, Lbin/mt/janitor/Lock;->wipeAll(Ljava/io/File;)V

    invoke-static {v2}, Lbin/mt/janitor/Lock;->chmodRO(Ljava/io/File;)V

    invoke-static {v3}, Lbin/mt/janitor/Lock;->chmodRW(Ljava/io/File;)V

    invoke-static {v3}, Lbin/mt/janitor/Lock;->wipeAll(Ljava/io/File;)V

    invoke-static {v3}, Lbin/mt/janitor/Lock;->chmodRO(Ljava/io/File;)V

    const/4 v5, 0x0

    :goto_ext2
    array-length v6, v4

    if-ge v5, v6, :cond_wiped

    aget-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    invoke-static {v6}, Lbin/mt/janitor/Lock;->chmodRW(Ljava/io/File;)V

    invoke-static {v6}, Lbin/mt/janitor/Lock;->wipeAll(Ljava/io/File;)V

    invoke-static {v6}, Lbin/mt/janitor/Lock;->chmodRO(Ljava/io/File;)V

    goto :goto_ext2

    :cond_wiped
    if-eqz v1, :cond_flag

    goto :goto_log

    :cond_flag
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "cache_locked"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :goto_log
    const-string v2, "Janitor"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Lock: cache storage locked (total="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_none
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

# Restore write permission recursively (so we can wipe a locked tree again).
.method private static chmodRW(Ljava/io/File;)V
    .registers 5
    # p0 = v4; v0 kids, v1 i, v2 child, v3 bool

    if-eqz p0, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_file

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_self

    const/4 v1, 0x0

    :goto_loop
    array-length v3, v0

    if-ge v1, v3, :cond_self

    aget-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v2}, Lbin/mt/janitor/Lock;->chmodRW(Ljava/io/File;)V

    goto :goto_loop

    :cond_self
    const/4 v3, 0x1

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setWritable(ZZ)Z

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    goto :cond_done

    :cond_file
    const/4 v3, 0x1

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setWritable(ZZ)Z

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    :cond_done
    return-void
.end method

# Write-protect recursively: dirs r-x, files r--. Owner write bit removed -
# the app itself cannot create/delete cache entries anymore.
.method private static chmodRO(Ljava/io/File;)V
    .registers 5
    # p0 = v4

    if-eqz p0, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_file

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_self

    const/4 v1, 0x0

    :goto_loop
    array-length v3, v0

    if-ge v1, v3, :cond_self

    aget-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v2}, Lbin/mt/janitor/Lock;->chmodRO(Ljava/io/File;)V

    goto :goto_loop

    :cond_self
    const/4 v3, 0x1

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setWritable(ZZ)Z

    goto :cond_done

    :cond_file
    const/4 v3, 0x1

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setReadable(ZZ)Z

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setExecutable(ZZ)Z

    invoke-virtual {p0, v3, v3}, Ljava/io/File;->setWritable(ZZ)Z

    :cond_done
    return-void
.end method

# Recursive size in bytes (public so all janitor classes can use it).
.method public static sizeOfJ(Ljava/io/File;)J
    .registers 10
    # p0 = v9; v0 kids, v1 i, v2 f, v3/v4 tmp, v5/v6 total, v7 int tmp

    const-wide/16 v5, 0x0

    if-eqz p0, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_file

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_done

    const/4 v1, 0x0

    :goto_loop
    array-length v7, v0

    if-ge v1, v7, :cond_done

    aget-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v2}, Lbin/mt/janitor/Lock;->sizeOfJ(Ljava/io/File;)J

    move-result-wide v3

    add-long/2addr v5, v3

    goto :goto_loop

    :cond_file
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v5

    :cond_done
    return-wide v5
.end method

# Delete every child recursively; the root itself is kept.
.method private static wipeAll(Ljava/io/File;)V
    .registers 5
    # p0 = v4; v0 kids, v1 i, v2 child, v3 bool

    if-eqz p0, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_done

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_done

    const/4 v1, 0x0

    :goto_loop
    array-length v3, v0

    if-ge v1, v3, :cond_done

    aget-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_del

    invoke-static {v2}, Lbin/mt/janitor/Lock;->wipeAll(Ljava/io/File;)V

    :cond_del
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_loop

    :cond_done
    return-void
.end method
