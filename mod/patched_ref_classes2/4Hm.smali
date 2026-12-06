.class public final LX/4Hm;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile L:Lcom/orbu/core/init/HardBlockConfig;

.field public static LB:Ljava/lang/String;

.field public static LBL:Z


# direct methods
.method public static constructor <clinit>()V
    .registers 0

    return-void
.end method

# patched v6: never arm native network hard-block
# patched v6b: explicitly DISARM native hard-block (keep native init path intact)
.method public static L()V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v1, v2, v3, v4}, Lcom/orbu/core/init/TTKNativeNetworkManager;->setNativeHardBlockConfig(ZZZLjava/util/List;Ljava/util/List;)V

    return-void
.end method

# patched v6: no domain/zone is hard-blocked
.method public static LB(LX/ACs;)Z
    .registers 1

    const/4 v0, 0x0

    return v0
.end method

# patched v6: hard-block evaluator neutralized (all regions allowed)
# patched v6b: config evaluator -> explicit native disarm only
.method public static LC()V
    .registers 1

    invoke-static {}, LX/4Hm;->L()V

    return-void
.end method
