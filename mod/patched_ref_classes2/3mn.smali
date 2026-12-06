.class public final LX/3mn;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static L:Ljava/lang/String; = null

.field public static LB:LX/4R2; = null

.field public static LBL:Ljava/lang/String; = null

.field public static LC:I = 0x0

.field public static LCC:I = 0x0

.field public static LCCII:Ljava/lang/String; = null

.field public static LCI:Ljava/lang/String; = "2.15.0"

.field public static final LD:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static LF:Z

.field public static volatile LFF:Lorg/json/JSONObject;

.field public static LFFFF:Ljava/lang/String;

.field public static LFFL:Ljava/lang/String;

.field public static LFFLLL:Ljava/lang/String;

.field public static final LFI:Ljava/lang/Object;

.field public static LFLL:LX/4uR;

.field public static LI:LX/3mm;

.field public static LICI:Ljava/lang/String;

.field public static volatile LII:Z

.field public static volatile LIII:Z


# direct methods
.method public static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, LX/3mn;->LD:Ljava/util/concurrent/ConcurrentHashMap;

    const/4 v0, 0x0

    sput-boolean v0, LX/3mn;->LF:Z

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LX/3mn;->LFI:Ljava/lang/Object;

    const/4 v0, 0x1

    sput-boolean v0, LX/3mn;->LIII:Z

    return-void
.end method

.method public static L(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .registers 5

    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    :try_start_10
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_4
    :try_end_18
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_18} :catch_18

    :catch_18
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_4

    :cond_1d
    return-void
.end method

.method public static LB(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    sget-object v0, LX/3mn;->L:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    sget-object v0, LX/3mn;->L:Ljava/lang/String;

    return-object v0

    :cond_b
    sget-object v0, LX/3mn;->LB:LX/4R2;

    if-eqz v0, :cond_14

    invoke-interface {v0}, LX/4R2;->LB()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    const/4 v3, 0x0

    :try_start_15
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v0, 0x80

    invoke-virtual {v2, v1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v0, :cond_29

    sput-object v3, LX/3mn;->L:Ljava/lang/String;
    :try_end_29
    .catchall {:try_start_15 .. :try_end_29} :catchall_29

    :catchall_29
    :cond_29
    return-object v3
.end method

.method public static LBL(Landroid/content/Context;Lorg/json/JSONObject;Z)Z
    .registers 14

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    sget-object v1, LX/3mn;->LFI:Ljava/lang/Object;

    monitor-enter v1

    :try_start_8
    sget-object v0, LX/3mn;->LFF:Lorg/json/JSONObject;

    const/4 v3, 0x1

    if-eqz v0, :cond_18

    sget-boolean v0, LX/3mn;->LII:Z

    if-ne v0, p2, :cond_18

    sget-object v0, LX/3mn;->LFF:Lorg/json/JSONObject;

    invoke-static {v0, p1}, LX/3mn;->L(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    monitor-exit v1

    return v3

    :cond_18
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_8 .. :try_end_19} :catchall_75e

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const/4 v7, 0x0

    :try_start_1f
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_24} :catch_754

    :try_start_24
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/16 v0, 0x80

    invoke-virtual {v1, v4, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v9, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    sget-object v0, LX/3mn;->L:Ljava/lang/String;

    if-eqz v0, :cond_55

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_55

    const-string v1, "channel"

    sget-object v0, LX/3mn;->L:Ljava/lang/String;

    invoke-virtual {v6, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_41
    :goto_41
    const-string v8, ""

    if-eqz v9, :cond_6c

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6c

    const-string v1, "appkey"

    invoke-virtual {v9, v8}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6c

    :cond_55
    const-string v0, ""

    if-eqz v9, :cond_41

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_41

    const-string v0, "channel"

    invoke-virtual {v6, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_41
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_65} :catch_65

    :catch_65
    move-exception v0

    :try_start_66
    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_6c
    :goto_6c
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ea

    const-string v0, "package"

    invoke-virtual {v6, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v8, Landroid/os/Bundle;

    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    const-string v1, "real_package_name"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, LX/3j5;->LCI:LX/3jA;

    invoke-interface {v0, v8}, LX/3jA;->LII(Landroid/os/Bundle;)V

    :goto_8a
    sget-object v0, LX/3mn;->LB:LX/4R2;

    if-eqz v0, :cond_94

    invoke-interface {v0}, LX/4R2;->getVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, LX/3mn;->LBL:Ljava/lang/String;

    :cond_94
    const-string v1, "app_version"

    sget-object v0, LX/3mn;->LBL:Ljava/lang/String;

    invoke-virtual {v6, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, LX/3mn;->LB:LX/4R2;

    if-eqz v0, :cond_a5

    invoke-interface {v0}, LX/4R2;->getVersionCode()I

    move-result v0

    sput v0, LX/3mn;->LC:I

    :cond_a5
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v4, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_be

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->labelRes:I

    if-lez v0, :cond_be

    const-string v1, "display_name"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_be
    sget-object v0, LX/3mn;->LB:LX/4R2;

    if-eqz v0, :cond_fb

    invoke-interface {v0}, LX/4R2;->getUpdateVersionCode()I

    move-result v1

    if-lez v1, :cond_cd

    const-string v0, "update_version_code"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_cd
    sget-object v0, LX/3mn;->LB:LX/4R2;

    invoke-interface {v0}, LX/4R2;->getManifestVersionCode()I

    move-result v1

    if-lez v1, :cond_da

    const-string v0, "manifest_version_code"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_da
    const-string v0, ""

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f4

    const-string v1, "app_version_minor"

    const-string v0, ""

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_fb

    :cond_ea
    const-string v1, "package"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8a

    :cond_f4
    const-string v1, "app_version_minor"

    const-string v0, ""

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_fb
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_fb} :catch_754

    :cond_fb
    :goto_fb
    const-string v8, "channel"

    const-string v4, "appkey"

    const-string v1, "package"

    const-string v0, "app_version"

    filled-new-array {v8, v4, v1, v0}, [Ljava/lang/String;

    move-result-object v9

    :try_start_107
    sget v0, LX/3mn;->LCC:I

    if-nez v0, :cond_115

    sget-object v0, LX/3mn;->LB:LX/4R2;

    if-eqz v0, :cond_115

    invoke-interface {v0}, LX/4R2;->getAid()I

    move-result v0

    sput v0, LX/3mn;->LCC:I

    :cond_115
    const-string v1, "aid"

    sget v0, LX/3mn;->LCC:I

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/4 v4, 0x0

    :cond_11d
    aget-object v8, v9, v4

    invoke-virtual {v6, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_148

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "RegistrationHeaderHelper init fail empty field: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, LX/3ao;->LCC(Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v0, "appkey"

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14b

    goto :goto_151

    :cond_148
    invoke-virtual {v2, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_14b
    add-int/lit8 v4, v4, 0x1

    const/4 v0, 0x4

    if-lt v4, v0, :cond_11d

    goto :goto_152

    :goto_151
    return v7

    :goto_152
    const-string v1, "version_code"

    sget v0, LX/3mn;->LC:I

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "sdk_version"

    sget-object v0, LX/3mn;->LCI:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sdk_target_version"

    const/16 v0, 0x1d

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "git_hash"

    const-string v0, "6dbc7f9"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os"

    const-string v0, "Android"

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_version"

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_api"

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "device_model"

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "device_brand"

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "device_manufacturer"

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "cpu_abi"

    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    sget-object v1, LX/3mn;->LCCII:Ljava/lang/String;

    if-nez v1, :cond_1a5

    const-string v1, ""

    :cond_1a5
    const-string v0, "release_build"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1af
    :try_end_1ab
    .catch Ljava/lang/Exception; {:try_start_107 .. :try_end_1ab} :catch_1ab

    :catch_1ab
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    :goto_1af
    :try_start_1af
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v1, v6, Landroid/util/DisplayMetrics;->densityDpi:I

    const-string v0, "density_dpi"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/16 v0, 0x78

    if-eq v1, v0, :cond_1d0

    const/16 v0, 0xf0

    if-eq v1, v0, :cond_1cd

    const/16 v0, 0x140

    if-eq v1, v0, :cond_1d3

    const-string v1, "mdpi"

    goto :goto_1d5

    :cond_1cd
    const-string v1, "hdpi"

    goto :goto_1d5

    :cond_1d0
    const-string v1, "ldpi"

    goto :goto_1d5

    :cond_1d3
    const-string v1, "xhdpi"

    :goto_1d5
    const-string v0, "display_density"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "resolution"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v6, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1fc
    :try_end_1f8
    .catch Ljava/lang/Exception; {:try_start_1af .. :try_end_1f8} :catch_1f8

    :catch_1f8
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    :goto_1fc
    invoke-static {p0}, LX/3ml;->L(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v4

    :try_start_200
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_219

    const-string v0, "language"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_219
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    int-to-float v1, v0

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr v1, v0

    const v0, 0x4a5bba00    # 3600000.0f

    div-float/2addr v1, v0

    const/high16 v0, -0x3ec00000    # -12.0f

    cmpg-float v0, v1, v0

    if-gez v0, :cond_232

    const/high16 v1, -0x3ec00000    # -12.0f

    goto :goto_23a

    :cond_232
    const/high16 v0, 0x41400000    # 12.0f

    cmpl-float v0, v1, v0

    if-lez v0, :cond_23a

    const/high16 v1, 0x41400000    # 12.0f

    :cond_23a
    :goto_23a
    const-string v6, "timezone"

    float-to-double v0, v1

    invoke-virtual {v2, v6, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    invoke-static {p0}, LX/1aV;->LC(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v0, "access"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_251
    :try_end_24a
    .catch Ljava/lang/Exception; {:try_start_200 .. :try_end_24a} :catch_24a

    :catch_24a
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_251
    :try_start_251
    sget-object v1, LX/3mn;->LD:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_27d

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_261
    :goto_261
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    if-eqz v0, :cond_261

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_261

    :cond_27d
    const-string v1, "not_request_sender"

    sget-boolean v0, LX/3mn;->LF:Z

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_28c
    :try_end_285
    .catch Ljava/lang/Exception; {:try_start_251 .. :try_end_285} :catch_285

    :catch_285
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_28c
    :try_start_28c
    sget-object v0, LX/3j5;->LCC:LX/3jC;

    if-eqz v0, :cond_2c0

    invoke-interface {v0}, LX/3jC;->L()Ljava/lang/String;

    move-result-object v6

    :goto_294
    sget-object v0, LX/3j5;->LCC:LX/3jC;

    if-eqz v0, :cond_2b3

    invoke-interface {v0}, LX/3jC;->getNetworkOperator()Ljava/lang/String;

    move-result-object v1

    :goto_29c
    invoke-static {v6}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a7

    const-string v0, "carrier"

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2a7
    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2d4

    const-string v0, "mcc_mnc"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2d4

    :cond_2b3
    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v1

    goto :goto_29c

    :cond_2c0
    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v6

    goto :goto_294
    :try_end_2cd
    .catch Ljava/lang/Exception; {:try_start_28c .. :try_end_2cd} :catch_2cd

    :catch_2cd
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2d4
    :goto_2d4
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_2d9
    invoke-static {}, LX/3ap;->LFFFF()Z

    move-result v0

    if-eqz v0, :cond_2fa

    const-string v0, "MIUI-"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2e4
    :goto_2e4
    sget-object v0, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_39e

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v0, "rom"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_39e

    :cond_2fa
    invoke-static {}, LX/3ap;->LCCII()Z

    move-result v0

    if-eqz v0, :cond_306

    const-string v0, "FLYME-"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2e4

    :cond_306
    invoke-static {}, LX/3ap;->LC()Ljava/lang/String;

    move-result-object v6

    move-object v9, v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_315

    invoke-static {}, LX/3ap;->LC()Ljava/lang/String;

    move-result-object v9

    :cond_315
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_347

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v0, "emotionui"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_333

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v0, "magicui"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_347

    :cond_333
    :goto_333
    const-string v0, "EMUI-"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_338
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2e4

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "-"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2e4

    :cond_347
    sget-object v10, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v9, "huawei"

    if-nez v0, :cond_35b

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_333

    :cond_35b
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_36d

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_333

    :cond_36d
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v9, "honor"

    if-nez v0, :cond_37f

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_333

    :cond_37f
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_391

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_333

    :cond_391
    const-string v0, "HONOR"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_338

    goto :goto_333
    :try_end_39a
    .catchall {:try_start_2d9 .. :try_end_39a} :catchall_39a

    :catchall_39a
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    :cond_39e
    :goto_39e
    :try_start_39e
    const-string v10, "ro.vivo.os.build.display.id"
    :try_end_3a0
    .catchall {:try_start_39e .. :try_end_3a0} :catchall_544

    :try_start_3a0
    invoke-static {}, LX/3ap;->LFFFF()Z

    move-result v0
    :try_end_3a4
    .catchall {:try_start_3a0 .. :try_end_3a4} :catchall_536

    :try_start_3a4
    const-string v1, ""

    const-string v8, "_"

    if-eqz v0, :cond_3ce
    :try_end_3aa
    .catchall {:try_start_3a4 .. :try_end_3aa} :catchall_544

    :try_start_3aa
    invoke-static {}, LX/3ap;->LFFFF()Z

    move-result v0

    if-eqz v0, :cond_538

    const-string v0, "miui_"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "ro.miui.ui.version.name"

    invoke-static {v0}, LX/3yW;->LBL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build$VERSION;->INCREMENTAL:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_538

    :cond_3ce
    invoke-static {}, LX/3ap;->LCCII()Z

    move-result v0

    if-eqz v0, :cond_3e7

    sget-object v8, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    if-eqz v8, :cond_538

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v0, "flyme"

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_538

    move-object v1, v8

    goto/16 :goto_538

    :cond_3e7
    sget-object v9, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_3ed
    .catchall {:try_start_3aa .. :try_end_3ed} :catchall_536

    :try_start_3ed
    const-string v6, "oppo"

    if-nez v0, :cond_429
    :try_end_3f1
    .catchall {:try_start_3ed .. :try_end_3f1} :catchall_544

    :try_start_3f1
    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_429

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_538

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_538

    const-string v0, "coloros_"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v0, "ro.build.version.opporom"

    invoke-static {v0}, LX/3yW;->LBL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_538

    :cond_429
    invoke-static {}, LX/3ap;->LC()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_464

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v0, "emotionui"

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_447

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v0, "magicui"

    invoke-virtual {v6, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_464

    :cond_447
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_45d
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_46a

    goto :goto_467

    :cond_464
    const-string v6, ""

    goto :goto_45d

    :goto_467
    move-object v1, v6

    goto/16 :goto_538
    :try_end_46a
    .catchall {:try_start_3f1 .. :try_end_46a} :catchall_536

    :cond_46a
    :try_start_46a
    invoke-static {v10}, LX/1UR;->L(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_496
    :try_end_478
    .catchall {:try_start_46a .. :try_end_478} :catchall_496

    :try_start_478
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v10}, LX/1UR;->L(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "ro.vivo.product.version"

    invoke-static {v0}, LX/1UR;->L(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_538

    :catchall_496
    :cond_496
    sget-object v6, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-static {v6}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4c3

    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    const-string v0, "amigo"

    invoke-virtual {v9, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4c3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "ro.gn.sv.version"

    invoke-static {v0}, LX/3yW;->LBL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_538

    :cond_4c3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_509

    invoke-virtual {v9}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v9

    const-string v0, "360"

    invoke-virtual {v9, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4f0

    const-string v0, "qiku"

    invoke-virtual {v9, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_509

    :cond_4f0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ro.build.uiversion"

    invoke-static {v0}, LX/3yW;->LBL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_538

    :cond_509
    const-string v9, "ro.letv.release.version"

    invoke-static {v9}, LX/3yW;->LBL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_52f

    const-string v0, "eui_"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v9}, LX/3yW;->LBL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_52f
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_536

    goto :goto_538
    :try_end_536
    .catchall {:try_start_478 .. :try_end_536} :catchall_536

    :catchall_536
    :cond_536
    :try_start_536
    sget-object v1, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    :cond_538
    :goto_538
    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_548

    const-string v0, "rom_version"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_548
    :try_end_544
    .catchall {:try_start_536 .. :try_end_544} :catchall_544

    :catchall_544
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    :cond_548
    :goto_548
    :try_start_548
    invoke-static {p0}, LX/3yU;->L(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_55c

    const-string v0, "cdid"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_55c
    :try_end_558
    .catchall {:try_start_548 .. :try_end_558} :catchall_558

    :catchall_558
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    :cond_55c
    :goto_55c
    sget-object v0, LX/3mn;->LFFFF:Ljava/lang/String;

    invoke-static {v0}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5aa

    :try_start_564
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/16 v0, 0x40

    invoke-virtual {v6, v1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_5a1

    iget-object v1, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    if-eqz v1, :cond_5a1

    array-length v0, v1

    if-lt v0, v3, :cond_5a1

    aget-object v0, v1, v7

    if-nez v0, :cond_582

    sget-object v1, LX/3mn;->LFFFF:Ljava/lang/String;

    goto :goto_5ac

    :cond_582
    invoke-virtual {v0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v1

    if-eqz v1, :cond_59d
    :try_end_588
    .catch Ljava/lang/Exception; {:try_start_564 .. :try_end_588} :catch_5a4

    :try_start_588
    array-length v0, v1

    if-eqz v0, :cond_59d

    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->update([B)V

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v0

    invoke-static {v0}, LX/1aJ;->LC([B)Ljava/lang/String;

    move-result-object v0

    goto :goto_59e
    :try_end_59d
    .catch Ljava/lang/Exception; {:try_start_588 .. :try_end_59d} :catch_59d

    :catch_59d
    :cond_59d
    move-object v0, v5

    :goto_59e
    :try_start_59e
    sput-object v0, LX/3mn;->LFFFF:Ljava/lang/String;

    goto :goto_5aa

    :cond_5a1
    sget-object v1, LX/3mn;->LFFFF:Ljava/lang/String;

    goto :goto_5ac
    :try_end_5a4
    .catch Ljava/lang/Exception; {:try_start_59e .. :try_end_5a4} :catch_5a4

    :catch_5a4
    move-exception v1

    const-string v0, "RegistrationHeaderHelperfailed to inst package sianature: "

    invoke-static {v0, v1}, LX/3ao;->LB(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5aa
    :goto_5aa
    sget-object v1, LX/3mn;->LFFFF:Ljava/lang/String;

    :goto_5ac
    if-eqz v1, :cond_5b8

    :try_start_5ae
    const-string v0, "sig_hash"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_5b8
    :try_end_5b4
    .catch Lorg/json/JSONException; {:try_start_5ae .. :try_end_5b4} :catch_5b4

    :catch_5b4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_5b8
    :goto_5b8
    const-string v0, "app_language"

    invoke-interface {v4, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v0, "app_region"

    invoke-interface {v4, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez p2, :cond_5ed

    :try_start_5c6
    invoke-static {p0}, LX/3j8;->L(Landroid/content/Context;)Landroid/util/Pair;

    move-result-object v8

    sget-object v0, LX/3j5;->LCI:LX/3jA;

    invoke-interface {v0, p0}, LX/3jA;->LICI(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5ed

    if-eqz v8, :cond_5ed

    iget-object v0, v8, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-eqz v0, :cond_5e1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_5e1

    const/4 v7, 0x1

    :cond_5e1
    const-string v0, "gaid_limited"

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v1, "google_aid"

    iget-object v0, v8, Landroid/util/Pair;->first:Ljava/lang/Object;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5ed
    invoke-static {v6}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5f8

    const-string v0, "app_language"

    invoke-virtual {v2, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_5f8
    invoke-static {v5}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_603

    const-string v0, "app_region"

    invoke-virtual {v2, v0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_603
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    goto :goto_60b
    :try_end_607
    .catchall {:try_start_5c6 .. :try_end_607} :catchall_607

    :catchall_607
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    :goto_60b
    const-string v1, "app_track"

    const-string v0, ""

    invoke-interface {v4, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, LX/3mn;->LFFLLL:Ljava/lang/String;

    :try_start_615
    invoke-static {v0}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_62c

    const-string v4, "app_track"

    sget-object v1, LX/3mn;->LFFLLL:Ljava/lang/String;

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_62c
    :try_end_628
    .catchall {:try_start_615 .. :try_end_628} :catchall_628

    :catchall_628
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    :cond_62c
    :goto_62c
    sget-object v0, LX/3mn;->LFLL:LX/4uR;

    if-eqz v0, :cond_69a

    :try_start_630
    invoke-virtual {v0}, LX/3pQ;->L()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_63f

    const-string v0, "device_id"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_63f
    if-nez p2, :cond_654

    sget-object v1, LX/3mn;->LFLL:LX/4uR;

    iget-boolean v0, v1, LX/3pQ;->LB:Z

    if-eqz v0, :cond_68a

    const-string v1, ""

    :goto_649
    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_654

    const-string v0, "openudid"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_654
    sget-object v0, LX/3mn;->LFLL:LX/4uR;

    iget-object v1, v0, LX/3pQ;->LFF:Ljava/lang/String;

    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_663

    const-string v0, "install_id"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_663
    sget-object v0, LX/3mn;->LFLL:LX/4uR;

    iget-object v0, v0, LX/3pQ;->LC:LX/3ra;

    check-cast v0, LX/4rA;

    invoke-virtual {v0}, LX/4rA;->LB()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_678

    const-string v0, "clientudid"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_678
    sget-object v0, LX/3mn;->LFLL:LX/4uR;

    invoke-virtual {v0}, LX/3pQ;->LB()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_69a

    const-string v0, "klink_egdi"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_69a

    :cond_68a
    iget-object v0, v1, LX/3pQ;->LC:LX/3ra;

    check-cast v0, LX/4rA;

    invoke-virtual {v0}, LX/4rA;->LC()Ljava/lang/String;

    move-result-object v1

    goto :goto_649
    :try_end_693
    .catch Ljava/lang/Exception; {:try_start_630 .. :try_end_693} :catch_693

    :catch_693
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_69a
    :goto_69a
    sget-object v0, LX/3j5;->LCI:LX/3jA;

    invoke-interface {v0, p0}, LX/3jA;->LICI(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_6c2

    :try_start_6a2
    invoke-static {}, LX/3j5;->LB()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/3yV;->L(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6b8

    sget-object v0, LX/3j5;->LCI:LX/3jA;

    invoke-interface {v0}, LX/3jA;->getInstallId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LX/3yV;->L(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6c2

    :cond_6b8
    const-string v0, "new_user_mode"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    goto :goto_6c2
    :try_end_6be
    .catch Lorg/json/JSONException; {:try_start_6a2 .. :try_end_6be} :catch_6be

    :catch_6be
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_6c2
    :goto_6c2
    :try_start_6c2
    sget-object v0, LX/3j5;->LCC:LX/3jC;

    if-eqz v0, :cond_724

    invoke-interface {v0}, LX/3jC;->getCountry()Ljava/lang/String;

    move-result-object v1

    :goto_6ca
    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6d5

    const-string v0, "region"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6d5
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6ec

    const-string v0, "tz_name"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_6ec
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeZone()Ljava/util/TimeZone;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {v4, v0, v1}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v0

    div-int/lit16 v1, v0, 0x3e8

    const-string v0, "tz_offset"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    sget-object v0, LX/3j5;->LCC:LX/3jC;

    if-eqz v0, :cond_717

    invoke-interface {v0}, LX/3jC;->LBL()Ljava/lang/String;

    move-result-object v1

    :goto_70b
    invoke-static {v1}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_731

    const-string v0, "sim_region"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_731

    :cond_717
    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v1

    goto :goto_70b

    :cond_724
    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v1

    goto :goto_6ca
    :try_end_72d
    .catchall {:try_start_6c2 .. :try_end_72d} :catchall_72d

    :catchall_72d
    move-exception v0

    invoke-static {v0}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    :cond_731
    :goto_731
    sget-object v0, LX/3mn;->LICI:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_745

    :try_start_739
    const-string v1, "old_did"

    sget-object v0, LX/3mn;->LICI:Ljava/lang/String;

    invoke-virtual {v2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_745
    :try_end_741
    .catch Lorg/json/JSONException; {:try_start_739 .. :try_end_741} :catch_741

    :catch_741
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_745
    :goto_745
    sget-object v1, LX/3mn;->LFI:Ljava/lang/Object;

    monitor-enter v1

    :try_start_748
    sput-object v2, LX/3mn;->LFF:Lorg/json/JSONObject;

    sput-boolean p2, LX/3mn;->LII:Z

    invoke-static {v2, p1}, LX/3mn;->L(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    monitor-exit v1

    return v3

    :catchall_751
    move-exception v0

    monitor-exit v1
    :try_end_753
    .catchall {:try_start_748 .. :try_end_753} :catchall_751

    throw v0

    :catch_754
    move-exception v1

    const-string v0, "RegistrationHeaderHelper init exception: "

    invoke-static {v0, v1}, LX/3ao;->LB(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1}, LX/3mn;->LCC(Ljava/lang/Throwable;)V

    return v7

    :catchall_75e
    move-exception v0

    :try_start_75f
    monitor-exit v1
    :try_end_760
    .catchall {:try_start_75f .. :try_end_760} :catchall_75e

    throw v0
.end method

.method public static LC()I
    .registers 1

    sget v0, LX/3mn;->LC:I

    if-gtz v0, :cond_e

    sget-object v0, LX/3mn;->LB:LX/4R2;

    if-eqz v0, :cond_e

    invoke-interface {v0}, LX/4R2;->getVersionCode()I

    move-result v0

    sput v0, LX/3mn;->LC:I

    :cond_e
    sget v0, LX/3mn;->LC:I

    return v0
.end method

.method public static LCC(Ljava/lang/Throwable;)V
    .registers 3

    sget-object v1, LX/3mn;->LB:LX/4R2;

    if-nez v1, :cond_5

    return-void

    :cond_5
    sget-object v0, LX/3mn;->LI:LX/3mm;

    invoke-interface {v1}, LX/4R2;->getContext()Landroid/content/Context;

    if-eqz v0, :cond_2a

    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LX/1aX;->LC(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2a

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1b
    const-string v0, "stack"

    invoke-virtual {v1, v0, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_25
    :try_end_21
    .catch Lorg/json/JSONException; {:try_start_1b .. :try_end_21} :catch_21

    :catch_21
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_25
    const-string v0, "device_register"

    invoke-static {v0, v1}, Lcom/ss/android/common/lib/AppLogNewUtils;->onEventV3(Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_2a
    return-void
.end method
