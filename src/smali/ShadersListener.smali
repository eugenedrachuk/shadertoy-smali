.class public Lshadertoy/app/ShadersListener;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field public final adapter: Landroid/widget/BaseAdapter;

.method public constructor <init>(Landroid/widget/BaseAdapter;) V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object; -> <init>() V
    iput-object p1, p0, Lshadertoy/app/ShadersListener; -> adapter: Landroid/widget/BaseAdapter;
    return-void
.end method

# overrides
.method public run() V
    .locals 1
    iget-object v0, p0, Lshadertoy/app/ShadersListener; -> adapter: Landroid/widget/BaseAdapter;
    invoke-virtual {v0}, Landroid/widget/BaseAdapter; -> notifyDataSetChanged() V
    return-void
.end method
