.class public final Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ss/android/ugc/aweme/journey/INewUserJourneyService;


# instance fields
.field public final L:LX/9yY;

.field public final LB:LX/9yY;


# direct methods
.method public constructor <init>()V
    .registers 2

    .prologue
    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    const/16 v0, 0x123

    .line 5
    invoke-static {v0}, LX/7tQ;->get$arr$(I)LX/7tQ;

    .line 8
    move-result-object v0

    .line 9
    invoke-static {v0}, LX/9ya;->LB(Lkotlin/jvm/functions/Function0;)LX/9yY;

    .line 12
    move-result-object v0

    .line 13
    iput-object v0, p0, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->L:LX/9yY;

    .line 15
    const/16 v0, 0x122

    .line 17
    invoke-static {v0}, LX/7tQ;->get$arr$(I)LX/7tQ;

    .line 20
    move-result-object v0

    .line 21
    invoke-static {v0}, LX/9ya;->LB(Lkotlin/jvm/functions/Function0;)LX/9yY;

    .line 24
    move-result-object v0

    .line 25
    iput-object v0, p0, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LB:LX/9yY;

    .line 27
    return-void
.end method

.method public static LFFLLL()Lcom/ss/android/ugc/aweme/journey/INewUserJourneyService;
    .registers 2

    .prologue
    .line 0
    const-class v1, Lcom/ss/android/ugc/aweme/journey/INewUserJourneyService;

    .line 2
    const/4 v0, 0x0

    .line 3
    invoke-static {v1, v0}, LX/40f;->L(Ljava/lang/Class;Z)Ljava/lang/Object;

    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_c

    .line 9
    check-cast v0, Lcom/ss/android/ugc/aweme/journey/INewUserJourneyService;

    .line 11
    return-object v0

    .line 12
    :cond_c
    sget-object v0, LX/40f;->LLLIIFF:Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;

    .line 14
    if-nez v0, :cond_23

    .line 16
    const-class v1, Lcom/ss/android/ugc/aweme/journey/INewUserJourneyService;

    .line 18
    monitor-enter v1

    .line 19
    :try_start_13
    sget-object v0, LX/40f;->LLLIIFF:Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;

    .line 21
    if-nez v0, :cond_1e

    .line 23
    new-instance v0, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;

    .line 25
    invoke-direct {v0}, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;-><init>()V

    .line 28
    sput-object v0, LX/40f;->LLLIIFF:Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;

    .line 30
    :cond_1e
    monitor-exit v1

    .line 31
    goto :goto_23

    .line 32
    :catchall_20
    move-exception v0

    .line 33
    monitor-exit v1
    :try_end_22
    .catchall {:try_start_13 .. :try_end_22} :catchall_20

    .line 34
    throw v0

    .line 35
    :cond_23
    :goto_23
    sget-object v0, LX/40f;->LLLIIFF:Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;

    .line 37
    return-object v0
.end method


# virtual methods
# patched v5: skip forced login (guest browse) -- NUJ主入口
.method public final L(LX/2dt;)Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final LB(Ljava/lang/String;)Z
    .registers 5

    .prologue
    .line 16777216
    invoke-static {}, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->LCCII()Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;

    .line 16777219
    move-result-object v0

    .line 16777220
    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;->LBL()Z

    .line 16777223
    move-result v0

    .line 16777224
    const/4 v2, 0x0

    .line 16777225
    if-eqz v0, :cond_c

    .line 16777227
    return v2

    .line 16777228
    :cond_c
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->L:LX/9yY;

    .line 16777230
    invoke-interface {v0}, LX/9yY;->getValue()Ljava/lang/Object;

    .line 16777233
    move-result-object v0

    .line 16777234
    check-cast v0, Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;

    .line 16777236
    invoke-interface {v0, p1}, Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;->LB(Ljava/lang/String;)Z

    .line 16777239
    move-result v0

    .line 16777240
    if-eqz v0, :cond_1b

    .line 16777242
    return v2

    .line 16777243
    :cond_1b
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LFI()Lcom/bytedance/keva/Keva;

    .line 16777246
    move-result-object v1

    .line 16777247
    const-string v0, "nuj_finished"

    .line 16777249
    invoke-virtual {v1, v0, v2}, Lcom/bytedance/keva/Keva;->getBoolean(Ljava/lang/String;Z)Z

    .line 16777252
    move-result v0

    .line 16777253
    if-eqz v0, :cond_28

    .line 16777255
    return v2

    .line 16777256
    :cond_28
    const/4 v0, 0x1

    .line 16777257
    return v0
.end method

# patched v5: skip forced login (guest browse) -- NUJ tryStart
.method public final LBL(LX/2dt;)Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final LC()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/ss/android/ugc/aweme/feed/model/Aweme;",
            ">;"
        }
    .end annotation

    .prologue
    .line 0
    sget-object v0, LX/6Fi;->LC:Ljava/util/Set;

    .line 2
    invoke-static {v0}, LX/Aid;->LILZL(Ljava/lang/Iterable;)Ljava/util/List;

    .line 5
    move-result-object v0

    .line 6
    return-object v0
.end method

# patched v5: skip forced login (guest browse) -- NUJ备用入口
.method public final LCC(LX/2dt;)Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final LCCII()Z
    .registers 4

    .prologue
    .line 0
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LFI()Lcom/bytedance/keva/Keva;

    .line 3
    move-result-object v0

    .line 4
    const-string v2, "show_extra_login"

    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {v0, v2, v1}, Lcom/bytedance/keva/Keva;->getBoolean(Ljava/lang/String;Z)Z

    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_16

    .line 13
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LFI()Lcom/bytedance/keva/Keva;

    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v0, v2, v1}, Lcom/bytedance/keva/Keva;->storeBoolean(Ljava/lang/String;Z)V

    .line 20
    const/4 v0, 0x1

    .line 21
    return v0

    .line 22
    :cond_16
    return v1
.end method

.method public final LCI()V
    .registers 1

    .prologue
    .line 0
    return-void
.end method

.method public final LD()V
    .registers 1

    .prologue
    .line 0
    return-void
.end method

.method public final LF(LX/64g;Ljava/lang/String;Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "LX/64g;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 50331648
    invoke-static {p1, p2, p3}, LX/6eL;->L(LX/64g;Ljava/lang/String;Ljava/util/Map;)V

    .line 50331651
    return-void
.end method

.method public final LFF()Z
    .registers 5

    .prologue
    .line 0
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LFI()Lcom/bytedance/keva/Keva;

    .line 3
    move-result-object v1

    .line 4
    const-string v0, "nuj_started"

    .line 6
    const/4 v3, 0x0

    .line 7
    invoke-virtual {v1, v0, v3}, Lcom/bytedance/keva/Keva;->getBoolean(Ljava/lang/String;Z)Z

    .line 10
    move-result v2

    .line 11
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LFI()Lcom/bytedance/keva/Keva;

    .line 14
    move-result-object v1

    .line 15
    const-string v0, "nuj_finished"

    .line 17
    invoke-virtual {v1, v0, v3}, Lcom/bytedance/keva/Keva;->getBoolean(Ljava/lang/String;Z)Z

    .line 20
    move-result v0

    .line 21
    if-eqz v2, :cond_1a

    .line 23
    if-nez v0, :cond_1a

    .line 25
    const/4 v3, 0x1

    .line 26
    :cond_1a
    return v3
.end method

.method public final LFFFF()I
    .registers 5

    .prologue
    .line 0
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LFI()Lcom/bytedance/keva/Keva;

    .line 3
    move-result-object v1

    .line 4
    const-string v0, "nuj_started"

    .line 6
    const/4 v3, 0x0

    .line 7
    invoke-virtual {v1, v0, v3}, Lcom/bytedance/keva/Keva;->getBoolean(Ljava/lang/String;Z)Z

    .line 10
    move-result v2

    .line 11
    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LFI()Lcom/bytedance/keva/Keva;

    .line 14
    move-result-object v1

    .line 15
    const-string v0, "nuj_finished"

    .line 17
    invoke-virtual {v1, v0, v3}, Lcom/bytedance/keva/Keva;->getBoolean(Ljava/lang/String;Z)Z

    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_19

    .line 23
    const/4 v0, 0x3

    .line 24
    return v0

    .line 25
    :cond_19
    if-eqz v2, :cond_1d

    .line 27
    const/4 v0, 0x2

    .line 28
    return v0

    .line 29
    :cond_1d
    const/4 v0, 0x1

    .line 30
    return v0
.end method

.method public final LFFL()V
    .registers 1

    .prologue
    .line 0
    return-void
.end method

.method public final LFI()Lcom/bytedance/keva/Keva;
    .registers 2

    .prologue
    .line 0
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/journey/NewUserJourneyService;->LB:LX/9yY;

    .line 2
    invoke-interface {v0}, LX/9yY;->getValue()Ljava/lang/Object;

    .line 5
    move-result-object v0

    .line 6
    check-cast v0, Lcom/bytedance/keva/Keva;

    .line 8
    return-object v0
.end method
