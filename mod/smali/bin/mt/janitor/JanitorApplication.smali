.class public Lbin/mt/janitor/JanitorApplication;
.super Lcom/ss/android/ugc/aweme/host/shell/ShellApplication;
.source "JanitorApplication.smali"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/ss/android/ugc/aweme/host/shell/ShellApplication;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .registers 1

    invoke-super {p0}, Lcom/ss/android/ugc/aweme/host/shell/ShellApplication;->onCreate()V

    invoke-static {p0}, Lbin/mt/janitor/Janitor;->kick(Landroid/content/Context;)V

    return-void
.end method
