.class public Lcom/orbu/core/init/TTKNativeNetworkManager;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static active:Ljava/util/concurrent/atomic/AtomicInteger;

.field public static final callbackList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "LX/4MG;",
            ">;"
        }
    .end annotation
.end field

.field public static inited:Z

.field public static isNativeDebug:Z

.field public static loaded:Z

.field public static final mGetSandboxStateCall:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final mUserRegionCall:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static pendingDebug:Z

.field public static pool:Ljava/util/concurrent/ExecutorService;

.field public static pumbaaAspectEnable:Ljava/util/concurrent/atomic/AtomicInteger;

.field public static pumbaaSoloaded:Z


# direct methods
.method public static constructor <clinit>()V
    .registers 2

    const/4 v1, -0x1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pumbaaAspectEnable:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {}, LX/18u;->LI()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pool:Ljava/util/concurrent/ExecutorService;

    sput-boolean v1, Lcom/orbu/core/init/TTKNativeNetworkManager;->isNativeDebug:Z

    sput-boolean v1, Lcom/orbu/core/init/TTKNativeNetworkManager;->pendingDebug:Z

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    sput-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->callbackList:Ljava/util/Set;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->mUserRegionCall:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->mGetSandboxStateCall:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic L(ZZZLjava/util/List;Ljava/util/List;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/orbu/core/init/TTKNativeNetworkManager;->lambda$setNativeHardBlockConfig$0(ZZZLjava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic LB(I)V
    .registers 1

    invoke-static {p0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->lambda$loadPumbaa$4(I)V

    return-void
.end method

.method public static synthetic LBL(I)V
    .registers 1

    invoke-static {p0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->lambda$active$3(I)V

    return-void
.end method

.method public static synthetic LC()V
    .registers 0

    invoke-static {}, Lcom/orbu/core/init/TTKNativeNetworkManager;->lambda$tryUnHook$2()V

    return-void
.end method

.method public static synthetic LCC(Z)V
    .registers 1

    invoke-static {p0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->lambda$setDebug$1(Z)V

    return-void
.end method

.method public static active(I)V
    .registers 4

    sget-object v2, Lcom/orbu/core/init/TTKNativeNetworkManager;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, LY/ARunnableS2S0001000_1;

    const/4 v0, 0x1

    invoke-direct {v1, p0, v0}, LY/ARunnableS2S0001000_1;-><init>(II)V

    invoke-interface {v2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static activeSDK(I)V
    .registers 4

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-eq p0, v0, :cond_2b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    const/4 v2, 0x0

    :try_start_c
    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->callbackList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pumbaaAspectEnable:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-static {p0, v1, v0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->activesdk(IZI)I

    invoke-static {}, LX/4Hm;->L()V

    return-void
    :try_end_26
    .catchall {:try_start_c .. :try_end_26} :catchall_26

    :catchall_26
    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_2b
    return-void
.end method

.method public static native activesdk(IZI)I
.end method

.method public static native doNativeNetworkValidate(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;ILjava/lang/String;I)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "I)I"
        }
    .end annotation
.end method

.method public static getPumbaaAspectEnable()I
    .registers 1

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pumbaaAspectEnable:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public static getSandboxState()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->mGetSandboxStateCall:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Callable;

    if-eqz v0, :cond_11

    :try_start_a
    invoke-interface {v0}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_11

    :catchall_11
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getStoreRegion()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->mUserRegionCall:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Callable;

    if-eqz v0, :cond_11

    :try_start_a
    invoke-interface {v0}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_11

    :catchall_11
    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public static inTargetBlockRuleHashList()Z
    .registers 4

    sget-object v0, LX/51G;->L:LX/51G;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LX/49D;->LB()Ljava/lang/String;

    move-result-object v3

    const/4 v2, 0x0

    const/4 v1, 0x1

    if-eqz v3, :cond_22

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_22

    sget-object v0, LX/4Hm;->L:Lcom/orbu/core/init/HardBlockConfig;

    if-eqz v0, :cond_22

    iget-object v0, v0, Lcom/orbu/core/init/HardBlockConfig;->targetBlockRuleHashList:Ljava/util/List;

    if-eqz v0, :cond_22

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v1, :cond_22

    const/4 v2, 0x1

    :cond_22
    return v2
.end method

.method public static initNetConfig(Lcom/orbu/core/config/BootConfig;)V
    .registers 1

    if-eqz p0, :cond_5

    :try_start_2
    invoke-static {p0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->initnetconfig(Lcom/orbu/core/config/BootConfig;)V
    :try_end_5
    .catchall {:try_start_2 .. :try_end_5} :catchall_5

    :catchall_5
    :cond_5
    return-void
.end method

.method public static native initcall(IZ)I
.end method

.method public static initializeSDK(J)V
    .registers 3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    :try_start_3
    sget-object p1, LX/51G;->L:LX/51G;

    invoke-virtual {p1}, LX/51G;->LD()I

    move-result p0

    invoke-virtual {p1}, LX/51G;->LC()Z

    move-result v0

    invoke-static {p0, v0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->initcall(IZ)I

    invoke-virtual {p1}, LX/51G;->LF()Lcom/orbu/core/config/BootConfig;

    move-result-object v0

    invoke-static {v0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->initNetConfig(Lcom/orbu/core/config/BootConfig;)V

    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pendingDebug:Z

    if-eqz v0, :cond_20

    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->isNativeDebug:Z

    invoke-static {v0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->setNativeDebug(Z)V

    :cond_20
    const/4 v0, 0x1

    sput-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->inited:Z
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_23

    :catchall_23
    return-void
.end method

.method public static native initnetconfig(Lcom/orbu/core/config/BootConfig;)V
.end method

.method public static isActive()Z
    .registers 1

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->active:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public static native isNativeNetworkResultNeedBlock(ILjava/lang/String;)Z
.end method

.method public static isSoLoaded()Z
    .registers 1

    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->loaded:Z

    return v0
.end method

.method public static synthetic lambda$active$3(I)V
    .registers 1

    invoke-static {}, Lcom/orbu/core/init/TTKNativeNetworkManager;->load()V

    invoke-static {p0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->activeSDK(I)V

    return-void
.end method

.method public static synthetic lambda$loadPumbaa$4(I)V
    .registers 2

    invoke-static {}, Lcom/orbu/core/init/TTKNativeNetworkManager;->preloadPumbaaNativeNetwork()V

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pumbaaAspectEnable:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public static synthetic lambda$setDebug$1(Z)V
    .registers 2

    :try_start_0
    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->loaded:Z

    if-eqz v0, :cond_8

    invoke-static {p0}, Lcom/orbu/core/init/TTKNativeNetworkManager;->setNativeDebug(Z)V

    return-void

    :cond_8
    const/4 v0, 0x1

    sput-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pendingDebug:Z
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_b

    :catchall_b
    return-void
.end method

.method public static synthetic lambda$setNativeHardBlockConfig$0(ZZZLjava/util/List;Ljava/util/List;)V
    .registers 6

    :try_start_0
    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->loaded:Z

    if-eqz v0, :cond_7

    invoke-static {p0, p1, p2, p3, p4}, Lcom/orbu/core/init/TTKNativeNetworkManager;->setNativeHardBlockConfigInner(ZZZLjava/util/List;Ljava/util/List;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_7

    :catchall_7
    :cond_7
    return-void
.end method

.method public static synthetic lambda$tryUnHook$2()V
    .registers 1

    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->inited:Z

    if-eqz v0, :cond_7

    :try_start_4
    invoke-static {}, Lcom/orbu/core/init/TTKNativeNetworkManager;->unhook()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_7} :catch_7

    :catch_7
    :cond_7
    return-void
.end method

.method public static load()V
    .registers 3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->loaded:Z

    if-nez v0, :cond_b

    invoke-static {}, Lcom/orbu/core/init/TTKNativeNetworkManager;->loadNativeLibrary()Z

    :cond_b
    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->inited:Z

    if-nez v0, :cond_12

    invoke-static {v1, v2}, Lcom/orbu/core/init/TTKNativeNetworkManager;->initializeSDK(J)V

    :cond_12
    return-void
.end method

.method public static loadNativeLibrary()Z
    .registers 1

    :try_start_0
    const-string v0, "orbuculumadapter"

    invoke-static {v0}, LX/18u;->LIL(Ljava/lang/String;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->loaded:Z

    return v0
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_9

    :catchall_9
    const/4 v0, 0x0

    return v0
.end method

.method public static loadPumbaa(I)V
    .registers 4

    sget-object v2, Lcom/orbu/core/init/TTKNativeNetworkManager;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, LY/ARunnableS2S0001000_1;

    const/4 v0, 0x0

    invoke-direct {v1, p0, v0}, LY/ARunnableS2S0001000_1;-><init>(II)V

    invoke-interface {v2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static preloadPumbaaNativeNetwork()V
    .registers 1

    sget-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pumbaaSoloaded:Z

    if-nez v0, :cond_c

    :try_start_4
    const-string v0, "pumbaa-network"

    invoke-static {v0}, LX/18u;->LIL(Ljava/lang/String;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pumbaaSoloaded:Z
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_c

    :catchall_c
    :cond_c
    return-void
.end method

.method public static send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZZ)V
    .registers 10

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->callbackList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/4MG;

    invoke-interface/range {v2 .. v9}, LX/4MG;->LB(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZZ)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public static send(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZZ)V
    .registers 19

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->callbackList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_6
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX/4MG;

    :try_start_12
    move-object v3, p0

    move-object v4, p1

    move-object v5, p4

    move v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-interface/range {v2 .. v9}, LX/4MG;->LB(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIZZ)V

    goto :goto_6

    :cond_20
    return-void
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_21} :catch_6
.end method

.method public static setDebug(Z)V
    .registers 4

    sput-boolean p0, Lcom/orbu/core/init/TTKNativeNetworkManager;->isNativeDebug:Z

    sget-object v2, Lcom/orbu/core/init/TTKNativeNetworkManager;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, LY/ARunnableS2S0010000_1;

    const/4 v0, 0x0

    invoke-direct {v1, p0, v0}, LY/ARunnableS2S0010000_1;-><init>(ZI)V

    invoke-interface {v2, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static setGetSandboxState(Ljava/util/concurrent/Callable;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->mGetSandboxStateCall:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public static setGetUserRegionCall(Ljava/util/concurrent/Callable;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->mUserRegionCall:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public static native setNativeDebug(Z)V
.end method

.method public static setNativeHardBlockConfig(ZZZLjava/util/List;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, LX/4Hn;

    invoke-direct/range {v1 .. v6}, LX/4Hn;-><init>(ZZZLjava/util/List;Ljava/util/List;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static native setNativeHardBlockConfigInner(ZZZLjava/util/List;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method public static setTTKNativeCallback(LX/4MG;)V
    .registers 2

    sget-object v0, Lcom/orbu/core/init/TTKNativeNetworkManager;->callbackList:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static tryUnHook()V
    .registers 3

    sget-object v2, Lcom/orbu/core/init/TTKNativeNetworkManager;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, LY/ARunnableS0S0000000_1;

    const/16 v0, 0xf

    invoke-direct {v1, v0}, LY/ARunnableS0S0000000_1;-><init>(I)V

    invoke-interface {v2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static native unhook()V
.end method
