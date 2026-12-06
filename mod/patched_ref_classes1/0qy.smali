.class public final LX/0qy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LX/0qz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# direct methods
.method public static L(Lcom/bytedance/bpea/basics/Cert;Ljava/lang/String;I)LX/13z;
    .registers 10

    new-instance v1, LX/13z;

    const-string v0, "country/carrier"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    sget-object v0, LX/144;->BPEA_ENTRY:LX/144;

    iget v0, v0, LX/144;->L:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "Collect"

    move-object v2, p0

    move-object v3, p1

    move p0, p2

    invoke-direct/range {v1 .. v7}, LX/13z;-><init>(Lcom/bytedance/bpea/basics/Cert;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;I)V

    return-object v1
.end method

# patched v4: region spoof -> bin/mt/janitor/Region.M (MCC+MNC)
.method public static LB(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 1

    invoke-static {}, Lbin/mt/janitor/Region;->M()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

# patched v4: region spoof -> bin/mt/janitor/Region.L (network country)
.method public static LBL(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 1

    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

# patched v4: region spoof -> bin/mt/janitor/Region.L (sim country)
.method public static LC(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 1

    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static LCC(Landroid/telephony/TelephonyManager;)Ljava/lang/String;
    .registers 4

    sget-object v2, LX/0ul;->L:Lcom/bytedance/bpea/basics/Cert;

    const/16 v0, 0xaf0

    invoke-static {v0, v2}, LX/0r3;->LB(ILcom/bytedance/bpea/basics/Cert;)LX/3bM;

    move-result-object v1

    new-instance v0, LX/2qJ;

    invoke-direct {v0, p0, v2}, LX/2qJ;-><init>(Landroid/telephony/TelephonyManager;Lcom/bytedance/bpea/basics/Cert;)V

    invoke-virtual {v1, v0}, LX/3bM;->LBL(Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method
