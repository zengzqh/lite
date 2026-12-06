.class public final LX/0r0;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = LX/0r1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
# patched v4: region spoof -> bin/mt/janitor/Region.L (locale country)
.method public static L(Ljava/util/Locale;)Ljava/lang/String;
    .registers 1

    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
