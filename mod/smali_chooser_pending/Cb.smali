.class public Lbin/mt/janitor/Cb;
.super Ljava/lang/Object;
.source "Cb.smali"

# v8: positive-button click -> apply the selection and close.
# v11 FIX: must declare the interface (passed to setPositiveButton).
.implements Landroid/content/DialogInterface$OnClickListener;

# instance fields
.field private ref:Lbin/mt/janitor/ChooserActivity;


# direct methods
.method public constructor <init>(Lbin/mt/janitor/ChooserActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lbin/mt/janitor/Cb;->ref:Lbin/mt/janitor/ChooserActivity;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object v0, p0, Lbin/mt/janitor/Cb;->ref:Lbin/mt/janitor/ChooserActivity;

    if-eqz v0, :cond_done

    invoke-virtual {v0}, Lbin/mt/janitor/ChooserActivity;->apply()V

    :cond_done
    return-void
.end method
