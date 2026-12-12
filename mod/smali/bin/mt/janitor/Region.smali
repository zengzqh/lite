.class public Lbin/mt/janitor/Region;
.super Ljava/lang/Object;
.source "Region.smali"


# v8: dynamic region (user-selectable at splash via ChooserActivity).
# L() = ISO country code, M() = MCC+MNC of a real carrier in that region.
# Persisted in SharedPreferences "janitor_prefs" key "region".

# static fields
.field private static sMccmnc:Ljava/lang/String;
.field private static sRegion:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "ID"

    sput-object v0, Lbin/mt/janitor/Region;->sRegion:Ljava/lang/String;

    const-string v0, "51010"

    sput-object v0, Lbin/mt/janitor/Region;->sMccmnc:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual/static methods
# 伪装的国家码（供地区漏斗调用）— 签名保持不变
.method public static L()Ljava/lang/String;
    .registers 1

    sget-object v0, Lbin/mt/janitor/Region;->sRegion:Ljava/lang/String;

    return-object v0
.end method

# 伪装的 MCC+MNC（供运营商漏斗调用）— 签名保持不变
.method public static M()Ljava/lang/String;
    .registers 1

    sget-object v0, Lbin/mt/janitor/Region;->sMccmnc:Ljava/lang/String;

    return-object v0
.end method

# v8: 设置地区（国家码），同步更新 MCCMNC
.method public static LC(Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_null

    sput-object p0, Lbin/mt/janitor/Region;->sRegion:Ljava/lang/String;

    invoke-static {p0}, Lbin/mt/janitor/Region;->LM(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lbin/mt/janitor/Region;->sMccmnc:Ljava/lang/String;

    :cond_null
    return-void
.end method

# v8: 国家码 -> MCCMNC 映射（未知码回退印尼 Telkomsel）
.method public static LM(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, "VN"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "45201"

    return-object v0

    :cond_1
    const-string v0, "TH"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "52001"

    return-object v0

    :cond_2
    const-string v0, "MY"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "50212"

    return-object v0

    :cond_3
    const-string v0, "PH"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "51502"

    return-object v0

    :cond_4
    const-string v0, "BR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v0, "72406"

    return-object v0

    :cond_5
    const-string v0, "MX"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "334020"

    return-object v0

    :cond_6
    const-string v0, "TR"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v0, "28601"

    return-object v0

    :cond_7
    const-string v0, "JP"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v0, "44010"

    return-object v0

    :cond_8
    const-string v0, "US"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string v0, "310260"

    return-object v0

    :cond_9
    const-string v0, "51010"

    return-object v0
.end method

# v8: 启动时从 SharedPreferences 载入已保存的地区（每个进程都要调用）
.method public static LB(Landroid/content/Context;)V
    .registers 6

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "region"

    const-string v2, "ID"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-static {v3}, Lbin/mt/janitor/Region;->LC(Ljava/lang/String;)V

    :cond_0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method
