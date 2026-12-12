.class public Lbin/mt/janitor/ChooserActivity;
.super Landroid/app/Activity;
.source "ChooserActivity.smali"

# v8: region chooser shown over the splash screen before entering the app.
# Uses only android.* system classes + hardcoded strings (no app resources).
# Back key blocked; "进入 TikTok" applies the selection and closes.


# static fields
.field static sCodes:[Ljava/lang/String;
.field static sLabels:[Ljava/lang/String;
.field static sPending:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

# apply the pending selection: persist + set + toast + finish (never throws)
.method public apply()V
    .registers 8
    # p0 = v7; v0 codes, v1 idx, v2 code, v3 prefs/editor, v4 str, v5 bool, v6 sb

    :try_start_0
    sget-object v0, Lbin/mt/janitor/ChooserActivity;->sCodes:[Ljava/lang/String;

    if-eqz v0, :cond_done

    sget v1, Lbin/mt/janitor/ChooserActivity;->sPending:I

    array-length v2, v0

    if-lt v1, v2, :cond_body

    const/4 v1, 0x0

    :cond_body
    aget-object v2, v0, v1

    const-string v3, "janitor_prefs"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "region"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {v2}, Lbin/mt/janitor/Region;->LC(Ljava/lang/String;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5730\u533a\u5df2\u5207\u6362: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {p0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_fin

    :catch_0
    nop

    :goto_fin
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_done
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10
    # p0 = v8, p1 = v9 (bundle)
    # v0 codes, v1 labels, v2 tmp str, v3 idx, v4 checked, v5 builder, v6 listener, v7 bool

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    :try_start_0
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lbin/mt/janitor/ChooserActivity;->sCodes:[Ljava/lang/String;

    # v11 FIX: reload the size into an int register - v0 is already an array
    # object here and cannot be used as the new-array size operand.
    const/16 v7, 0xa

    new-array v1, v7, [Ljava/lang/String;

    sput-object v1, Lbin/mt/janitor/ChooserActivity;->sLabels:[Ljava/lang/String;

    const/4 v3, 0x0

    const-string v2, "ID"

    aput-object v2, v0, v3

    const-string v2, "\u5370\u5c3c (ID)"

    aput-object v2, v1, v3

    const/4 v3, 0x1

    const-string v2, "VN"

    aput-object v2, v0, v3

    const-string v2, "\u8d8a\u5357 (VN)"

    aput-object v2, v1, v3

    const/4 v3, 0x2

    const-string v2, "TH"

    aput-object v2, v0, v3

    const-string v2, "\u6cf0\u56fd (TH)"

    aput-object v2, v1, v3

    const/4 v3, 0x3

    const-string v2, "MY"

    aput-object v2, v0, v3

    const-string v2, "\u9a6c\u6765\u897f\u4e9a (MY)"

    aput-object v2, v1, v3

    const/4 v3, 0x4

    const-string v2, "PH"

    aput-object v2, v0, v3

    const-string v2, "\u83f2\u5f8b\u5bbe (PH)"

    aput-object v2, v1, v3

    const/4 v3, 0x5

    const-string v2, "BR"

    aput-object v2, v0, v3

    const-string v2, "\u5df4\u897f (BR)"

    aput-object v2, v1, v3

    const/4 v3, 0x6

    const-string v2, "MX"

    aput-object v2, v0, v3

    const-string v2, "\u58a8\u897f\u54e5 (MX)"

    aput-object v2, v1, v3

    const/4 v3, 0x7

    const-string v2, "TR"

    aput-object v2, v0, v3

    const-string v2, "\u571f\u8033\u5176 (TR)"

    aput-object v2, v1, v3

    const/16 v3, 0x8

    const-string v2, "JP"

    aput-object v2, v0, v3

    const-string v2, "\u65e5\u672c (JP)"

    aput-object v2, v1, v3

    const/16 v3, 0x9

    const-string v2, "US"

    aput-object v2, v0, v3

    const-string v2, "\u7f8e\u56fd (US)"

    aput-object v2, v1, v3

    # ---- checked index = current region code ----
    invoke-static {}, Lbin/mt/janitor/Region;->L()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v3, 0x0

    :goto_find
    array-length v7, v0

    if-ge v3, v7, :cond_found

    aget-object v7, v0, v3

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_next

    move v4, v3

    goto :goto_find2

    :cond_next
    add-int/lit8 v3, v3, 0x1

    goto :goto_find

    :goto_find2
    nop

    :cond_found
    sput v4, Lbin/mt/janitor/ChooserActivity;->sPending:I

    # ---- dialog ----
    new-instance v5, Landroid/app/AlertDialog$Builder;

    invoke-direct {v5, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u9009\u62e9\u5730\u533a (Region)"

    invoke-virtual {v5, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v6, Lbin/mt/janitor/Ca;

    invoke-direct {v6}, Lbin/mt/janitor/Ca;-><init>()V

    invoke-virtual {v5, v1, v4, v6}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/String;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v6, Lbin/mt/janitor/Cb;

    invoke-direct {v6, p0}, Lbin/mt/janitor/Cb;-><init>(Lbin/mt/janitor/ChooserActivity;)V

    const-string v2, "\u8fdb\u5165 TikTok"

    invoke-virtual {v5, v2, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    return-void
.end method

# block the back key - the user must press "进入 TikTok"
.method public onBackPressed()V
    .registers 1

    return-void
.end method
