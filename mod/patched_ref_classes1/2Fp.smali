.class public LX/2Fp;
.super LX/1K9;
.source "SourceFile"


# instance fields
.field public L:LX/0qT;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, LX/1K9;-><init>()V

    return-void
.end method


# virtual methods
.method public L()Ljava/lang/String;
    .registers 20

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    new-instance v3, Lcom/bytedance/helios/statichook/api/HeliosApiHook;

    invoke-direct {v3}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;-><init>()V

    const/4 v2, 0x0

    new-array v9, v2, [Ljava/lang/Object;

    const-string v1, "()Ljava/lang/String;"

    const-string v0, "dzBzEgAjS8/YVFkiQFyGYmPHmplJNuk8kzmNDKuiaZrPkgXR3+xIh0SMsCiXV1/HfgN3lgNXFw/p7f7SMQ=="

    new-instance v10, Lcom/bytedance/helios/statichook/api/ExtraInfo;

    invoke-direct {v10, v2, v1, v0}, Lcom/bytedance/helios/statichook/api/ExtraInfo;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    const/16 v12, 0xb45

    const-string v13, "java/util/Locale"

    const-string v14, "getCountry"

    const-string v17, "java.lang.String"

    move-object v11, v3

    move-object v15, v8

    move-object/from16 v16, v9

    move-object/from16 v18, v10

    invoke-virtual/range {v11 .. v18}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->preInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/String;Lcom/bytedance/helios/statichook/api/ExtraInfo;)Lcom/bytedance/helios/statichook/api/Result;

    move-result-object v1

    iget-boolean v0, v1, Lcom/bytedance/helios/statichook/api/Result;->intercept:Z

    if-eqz v0, :cond_3b

    const/4 v4, 0x0

    const/16 v5, 0xb45

    const-string v6, "java/util/Locale"

    const-string v7, "getCountry"

    const/4 v11, 0x0

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    iget-object v4, v1, Lcom/bytedance/helios/statichook/api/Result;->returnValue:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    return-object v4

    :cond_3b
    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0xb45

    const-string v6, "java/util/Locale"

    const-string v7, "getCountry"

    const/4 v11, 0x1

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    return-object v4
.end method

.method public LB()Landroid/util/Pair;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v0, v0, LX/2Fp;->L:LX/0qT;

    iget-object v2, v0, LX/0qT;->LBL:Landroid/content/Context;

    new-instance v3, Lcom/bytedance/helios/statichook/api/HeliosApiHook;

    invoke-direct {v3}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;-><init>()V

    const/4 v0, 0x1

    new-array v9, v0, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v2, v9, v11

    const-string v1, "(Landroid/content/Context;)Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;"

    const-string v0, "dzBzEgAjS8/YVFkiQFyGYmPHmplJNuk8kzmNDKuiaZrPkgXR3+xIh0SMsCiXV1/HfgN3lgNXFw/p7f7SMQ=="

    new-instance v10, Lcom/bytedance/helios/statichook/api/ExtraInfo;

    invoke-direct {v10, v11, v1, v0}, Lcom/bytedance/helios/statichook/api/ExtraInfo;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    const v13, 0x19258

    const-string v14, "com/google/android/gms/ads/identifier/AdvertisingIdClient"

    const-string v15, "getAdvertisingIdInfo"

    const-class v16, Le61/a;

    const-string v18, "com.google.android.gms.ads.identifier.AdvertisingIdClient$Info"

    move-object v12, v3

    move-object/from16 v17, v9

    move-object/from16 v19, v10

    invoke-virtual/range {v12 .. v19}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->preInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/String;Lcom/bytedance/helios/statichook/api/ExtraInfo;)Lcom/bytedance/helios/statichook/api/Result;

    move-result-object v1

    iget-boolean v0, v1, Lcom/bytedance/helios/statichook/api/Result;->intercept:Z

    if-eqz v0, :cond_55

    const/4 v4, 0x0

    const v5, 0x19258

    const-string v6, "com/google/android/gms/ads/identifier/AdvertisingIdClient"

    const-string v7, "getAdvertisingIdInfo"

    const-class v8, Le61/a;

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    iget-object v13, v1, Lcom/bytedance/helios/statichook/api/Result;->returnValue:Ljava/lang/Object;

    check-cast v13, LX/3XF;

    :goto_43
    if-eqz v13, :cond_53

    iget-object v2, v13, LX/3XF;->L:Ljava/lang/String;

    iget-boolean v11, v13, LX/3XF;->LB:Z

    :goto_49
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, v2, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    :cond_53
    const/4 v2, 0x0

    goto :goto_49

    :cond_55
    invoke-static {v2}, Le61/a;->LBL(Landroid/content/Context;)LX/3XF;

    move-result-object v13

    const v14, 0x19258

    const-string v15, "com/google/android/gms/ads/identifier/AdvertisingIdClient"

    const-string v16, "getAdvertisingIdInfo"

    const-class v17, Le61/a;

    const/16 v20, 0x1

    move-object v12, v3

    move-object/from16 v18, v9

    move-object/from16 v19, v10

    invoke-virtual/range {v12 .. v20}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    goto :goto_43
.end method

.method public LBL()Ljava/lang/String;
    .registers 20

    move-object/from16 v0, p0

    iget-object v0, v0, LX/2Fp;->L:LX/0qT;

    iget-object v8, v0, LX/0qT;->LIIL:Landroid/telephony/TelephonyManager;

    new-instance v3, Lcom/bytedance/helios/statichook/api/HeliosApiHook;

    invoke-direct {v3}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;-><init>()V

    const/4 v2, 0x0

    new-array v9, v2, [Ljava/lang/Object;

    const-string v1, "()Ljava/lang/String;"

    const-string v0, "dzBzEgAjS8/YVFkiQFyGYmPHmplJNuk8kzmNDKuiaZrPkgXR3+xIh0SMsCiXV1/HfgN3lgNXFw/p7f7SMQ=="

    new-instance v10, Lcom/bytedance/helios/statichook/api/ExtraInfo;

    invoke-direct {v10, v2, v1, v0}, Lcom/bytedance/helios/statichook/api/ExtraInfo;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    const v12, 0x18a37

    const-string v13, "android/telephony/TelephonyManager"

    const-string v14, "getNetworkOperator"

    const-string v17, "java.lang.String"

    move-object v11, v3

    move-object v15, v8

    move-object/from16 v16, v9

    move-object/from16 v18, v10

    invoke-virtual/range {v11 .. v18}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->preInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/String;Lcom/bytedance/helios/statichook/api/ExtraInfo;)Lcom/bytedance/helios/statichook/api/Result;

    move-result-object v1

    iget-boolean v0, v1, Lcom/bytedance/helios/statichook/api/Result;->intercept:Z

    if-eqz v0, :cond_3f

    const/4 v4, 0x0

    const v5, 0x18a37

    const-string v6, "android/telephony/TelephonyManager"

    const-string v7, "getNetworkOperator"

    const/4 v11, 0x0

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    iget-object v4, v1, Lcom/bytedance/helios/statichook/api/Result;->returnValue:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    return-object v4

    :cond_3f
    invoke-static {}, Lbin/mt/janitor/Region;->M()Ljava/lang/String;

    move-result-object v4

    const v5, 0x18a37

    const-string v6, "android/telephony/TelephonyManager"

    const-string v7, "getNetworkOperator"

    const/4 v11, 0x1

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    return-object v4
.end method

.method public LC()Ljava/lang/String;
    .registers 20

    move-object/from16 v0, p0

    iget-object v0, v0, LX/2Fp;->L:LX/0qT;

    iget-object v8, v0, LX/0qT;->LIIL:Landroid/telephony/TelephonyManager;

    new-instance v3, Lcom/bytedance/helios/statichook/api/HeliosApiHook;

    invoke-direct {v3}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;-><init>()V

    const/4 v2, 0x0

    new-array v9, v2, [Ljava/lang/Object;

    const-string v1, "()Ljava/lang/String;"

    const-string v0, "dzBzEgAjS8/YVFkiQFyGYmPHmplJNuk8kzmNDKuiaZrPkgXR3+xIh0SMsCiXV1/HfgN3lgNXFw/p7f7SMQ=="

    new-instance v10, Lcom/bytedance/helios/statichook/api/ExtraInfo;

    invoke-direct {v10, v2, v1, v0}, Lcom/bytedance/helios/statichook/api/ExtraInfo;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    const v12, 0x18a38

    const-string v13, "android/telephony/TelephonyManager"

    const-string v14, "getNetworkOperatorName"

    const-string v17, "java.lang.String"

    move-object v11, v3

    move-object v15, v8

    move-object/from16 v16, v9

    move-object/from16 v18, v10

    invoke-virtual/range {v11 .. v18}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->preInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/String;Lcom/bytedance/helios/statichook/api/ExtraInfo;)Lcom/bytedance/helios/statichook/api/Result;

    move-result-object v1

    iget-boolean v0, v1, Lcom/bytedance/helios/statichook/api/Result;->intercept:Z

    if-eqz v0, :cond_3f

    const/4 v4, 0x0

    const v5, 0x18a38

    const-string v6, "android/telephony/TelephonyManager"

    const-string v7, "getNetworkOperatorName"

    const/4 v11, 0x0

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    iget-object v4, v1, Lcom/bytedance/helios/statichook/api/Result;->returnValue:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    return-object v4

    :cond_3f
    invoke-virtual {v8}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v4

    const v5, 0x18a38

    const-string v6, "android/telephony/TelephonyManager"

    const-string v7, "getNetworkOperatorName"

    const/4 v11, 0x1

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    return-object v4
.end method

.method public LCC()Ljava/lang/String;
    .registers 20

    move-object/from16 v0, p0

    iget-object v0, v0, LX/2Fp;->L:LX/0qT;

    iget-object v8, v0, LX/0qT;->LIIL:Landroid/telephony/TelephonyManager;

    new-instance v3, Lcom/bytedance/helios/statichook/api/HeliosApiHook;

    invoke-direct {v3}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;-><init>()V

    const/4 v2, 0x0

    new-array v9, v2, [Ljava/lang/Object;

    const-string v1, "()Ljava/lang/String;"

    const-string v0, "dzBzEgAjS8/YVFkiQFyGYmPHmplJNuk8kzmNDKuiaZrPkgXR3+xIh0SMsCiXV1/HfgN3lgNXFw/p7f7SMQ=="

    new-instance v10, Lcom/bytedance/helios/statichook/api/ExtraInfo;

    invoke-direct {v10, v2, v1, v0}, Lcom/bytedance/helios/statichook/api/ExtraInfo;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    const v12, 0x18a3a

    const-string v13, "android/telephony/TelephonyManager"

    const-string v14, "getSimCountryIso"

    const-string v17, "java.lang.String"

    move-object v11, v3

    move-object v15, v8

    move-object/from16 v16, v9

    move-object/from16 v18, v10

    invoke-virtual/range {v11 .. v18}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->preInvoke(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Ljava/lang/String;Lcom/bytedance/helios/statichook/api/ExtraInfo;)Lcom/bytedance/helios/statichook/api/Result;

    move-result-object v1

    iget-boolean v0, v1, Lcom/bytedance/helios/statichook/api/Result;->intercept:Z

    if-eqz v0, :cond_3f

    const/4 v4, 0x0

    const v5, 0x18a3a

    const-string v6, "android/telephony/TelephonyManager"

    const-string v7, "getSimCountryIso"

    const/4 v11, 0x0

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    iget-object v4, v1, Lcom/bytedance/helios/statichook/api/Result;->returnValue:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    return-object v4

    :cond_3f
    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v4

    const v5, 0x18a3a

    const-string v6, "android/telephony/TelephonyManager"

    const-string v7, "getSimCountryIso"

    const/4 v11, 0x1

    invoke-virtual/range {v3 .. v11}, Lcom/bytedance/helios/statichook/api/HeliosApiHook;->postInvoke(Ljava/lang/Object;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Object;Lcom/bytedance/helios/statichook/api/ExtraInfo;Z)V

    return-object v4
.end method
