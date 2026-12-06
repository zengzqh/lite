.class public final Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;


# instance fields
.field public final L:Lcom/ss/android/ugc/aweme/account_api/IAccountService;

.field public final LB:Lcom/ss/android/ugc/aweme/journey/IPreLoginService;

.field public final LBL:Lcom/bytedance/keva/Keva;


# direct methods
.method public constructor <init>()V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/ss/android/ugc/aweme/mini_account_impl/AccountManager;->LILLLLLL()Lcom/ss/android/ugc/aweme/account_api/IAccountService;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->L:Lcom/ss/android/ugc/aweme/account_api/IAccountService;

    invoke-static {}, Lcom/ss/android/ugc/aweme/journey/PreLoginService;->LI()Lcom/ss/android/ugc/aweme/journey/IPreLoginService;

    move-result-object v0

    iput-object v0, p0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->LB:Lcom/ss/android/ugc/aweme/journey/IPreLoginService;

    const-string v1, "nuj_repo"

    const/4 v0, 0x0

    invoke-static {v1, v0}, Lcom/bytedance/keva/KevaImpl;->getRepo(Ljava/lang/String;I)Lcom/bytedance/keva/Keva;

    move-result-object v4

    iput-object v4, p0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->LBL:Lcom/bytedance/keva/Keva;

    nop

    sget-object v1, LX/7xw;->LCC:Ljava/lang/String;

    sget-object v0, LX/6NM;->L:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    const-string v3, "new_install_flag"

    invoke-virtual {v4, v3}, Lcom/bytedance/keva/Keva;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_48

    invoke-static {}, LX/5bi;->L()Ljava/lang/Boolean;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->LC(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    const-string v1, "nuj_finished"

    const/4 v0, 0x1

    invoke-virtual {v4, v1, v0}, Lcom/bytedance/keva/Keva;->storeBoolean(Ljava/lang/String;Z)V

    :cond_3d
    invoke-static {}, LX/5bi;->L()Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->LC(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v4, v3, v0}, Lcom/bytedance/keva/Keva;->storeBoolean(Ljava/lang/String;Z)V

    :cond_48
    return-void
.end method

.method public static LCCII()Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;
    .registers 2

    const-class v1, Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;

    const/4 v0, 0x0

    invoke-static {v1, v0}, LX/40f;->L(Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_c

    check-cast v0, Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;

    return-object v0

    :cond_c
    sget-object v0, LX/40f;->LLLLLF:Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;

    if-nez v0, :cond_23

    const-class v1, Lcom/ss/android/ugc/aweme/account_api/IMandatoryLoginService;

    monitor-enter v1

    :try_start_13
    sget-object v0, LX/40f;->LLLLLF:Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;

    if-nez v0, :cond_1e

    new-instance v0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;

    invoke-direct {v0}, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;-><init>()V

    sput-object v0, LX/40f;->LLLLLF:Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;

    :cond_1e
    monitor-exit v1

    goto :goto_23

    :catchall_20
    move-exception v0

    monitor-exit v1
    :try_end_22
    .catchall {:try_start_13 .. :try_end_22} :catchall_20

    throw v0

    :cond_23
    :goto_23
    sget-object v0, LX/40f;->LLLLLF:Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;

    return-object v0
.end method


# virtual methods
# patched v5: skip forced login (guest browse) -- 入口key强制登录判定
.method public final L(Ljava/lang/String;)Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

# patched v5: skip forced login (guest browse) -- 新安装强制登录判定
.method public final LB(Ljava/lang/String;)Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final LBL()Z
    .registers 4

    invoke-static {}, LX/5ru;->L()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_8

    return v2

    :cond_8
    sget-object v1, LX/5bD;->L:LX/5bE;

    const-class v0, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;

    invoke-virtual {v1, v0, v2}, LX/5bE;->LBL(Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;

    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/local/test/LocalTestApi;->canSkipForcedLoginPanel()Z

    move-result v0

    return v0
.end method

.method public final LC(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    invoke-virtual {p0}, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->LBL()Z

    move-result v0

    const/4 v4, 0x0

    if-eqz v0, :cond_8

    return v4

    :cond_8
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->L:Lcom/ss/android/ugc/aweme/account_api/IAccountService;

    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/account_api/IAccountService;->isLogin()Z

    move-result v0

    if-eqz v0, :cond_11

    return v4

    :cond_11
    iget-object v0, p0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->LB:Lcom/ss/android/ugc/aweme/journey/IPreLoginService;

    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/journey/IPreLoginService;->LD()Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->LB:Lcom/ss/android/ugc/aweme/journey/IPreLoginService;

    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/journey/IPreLoginService;->LCI()Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->LB:Lcom/ss/android/ugc/aweme/journey/IPreLoginService;

    invoke-interface {v0}, Lcom/ss/android/ugc/aweme/journey/IPreLoginService;->LF()Z

    move-result v0

    if-eqz v0, :cond_2a

    return v4

    :cond_2a
    const-string v0, "enter_from_pre_login"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    return v4

    :cond_33
    :try_start_33
    invoke-static {}, Lcom/bytedance/ies/abmock/SettingsManager;->LBL()Lcom/bytedance/ies/abmock/SettingsManager;

    move-result-object v3

    const-string v2, "dynamic_mandatory_login_region"

    const-class v0, Lcom/ss/android/ugc/aweme/mini_account_impl/DynamicMandatoryLoginRegionConfig;

    sget-object v1, LX/8Mo;->L:Lcom/ss/android/ugc/aweme/mini_account_impl/DynamicMandatoryLoginRegionConfig;

    invoke-virtual {v3, v2, v0, v1}, Lcom/bytedance/ies/abmock/SettingsManager;->LD(Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/ss/android/ugc/aweme/mini_account_impl/DynamicMandatoryLoginRegionConfig;

    if-eqz v0, :cond_49

    move-object v1, v0

    goto :goto_49
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_47} :catch_47

    :catch_47
    sget-object v1, LX/8Mo;->L:Lcom/ss/android/ugc/aweme/mini_account_impl/DynamicMandatoryLoginRegionConfig;

    :cond_49
    :goto_49
    iget-boolean v0, v1, Lcom/ss/android/ugc/aweme/mini_account_impl/DynamicMandatoryLoginRegionConfig;->is_force_login:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_4f

    return v1

    :cond_4f
    invoke-virtual {p0, p1}, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->LB(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_56

    return v4

    :cond_56
    invoke-virtual {p0, p1}, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->L(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5d

    return v1

    :cond_5d
    return v4
.end method

.method public final LCC(Ljava/lang/String;LX/4K0;)V
    .registers 18

    iget-object v4, p0, Lcom/ss/android/ugc/aweme/mini_account_impl/MandatoryLoginService;->L:Lcom/ss/android/ugc/aweme/account_api/IAccountService;

    const/4 v0, 0x2

    new-array v3, v0, [Lkotlin/Pair;

    const-string v0, "enter_from"

    new-instance v1, Lkotlin/Pair;

    move-object/from16 v2, p1

    invoke-direct {v1, v0, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    aput-object v1, v3, v0

    invoke-static {}, LX/5bi;->L()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_38

    const-string v2, "first_launch"

    :goto_1d
    const-string v1, "enter_method"

    new-instance v0, Lkotlin/Pair;

    invoke-direct {v0, v1, v2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v7, 0x1

    aput-object v0, v3, v7

    invoke-static {v3}, LX/AWL;->LCI([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v10

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object/from16 v5, p2

    move-object v9, v8

    move v11, v7

    move v12, v6

    move v13, v6

    move v14, v6

    invoke-interface/range {v4 .. v14}, Lcom/ss/android/ugc/aweme/account_api/IAccountService;->LILLLL(LX/4K0;ZILjava/lang/Integer;LX/4K2;Ljava/util/Map;ZIZZ)V

    return-void

    :cond_38
    const-string v2, "non_first_launch"

    goto :goto_1d
.end method
