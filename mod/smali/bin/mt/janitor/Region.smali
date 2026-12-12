.class public Lbin/mt/janitor/Region;
.super Ljava/lang/Object;
.source "Region.smali"


# 目标地区配置（改这里即可切换伪装地区）
# REGION  : ISO 3166-1 alpha-2 大写国家码
# MCCMNC  : 该地区一个真实运营商的 MCC+MNC（印尼 Telkomsel = 51010）
.field public static final REGION:Ljava/lang/String; = "ID"
.field public static final MCCMNC:Ljava/lang/String; = "51010"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

# 伪装的国家码（供地区漏斗调用）
.method public static L()Ljava/lang/String;
    .registers 1

    const-string v0, "ID"

    return-object v0
.end method

# 伪装的 MCC+MNC（供运营商漏斗调用）
.method public static M()Ljava/lang/String;
    .registers 1

    const-string v0, "51010"

    return-object v0
.end method
