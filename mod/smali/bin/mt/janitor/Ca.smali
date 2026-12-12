.class public Lbin/mt/janitor/Ca;
.super Ljava/lang/Object;
.source "Ca.smali"

# v8: single-choice item click -> remember the pending index (static).
# v11 FIX: must declare the interface (passed to setSingleChoiceItems).
.implements Landroid/content/DialogInterface$OnClickListener;

# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    sput p2, Lbin/mt/janitor/ChooserActivity;->sPending:I

    return-void
.end method
