.class public Lshadertoy/app/ShadersListener;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field public final adapter: Landroid/widget/BaseAdapter;
.field public final loadMoreView: Lshadertoy/app/LoadMoreView;

.method public constructor <init>(Landroid/widget/BaseAdapter;Lshadertoy/app/LoadMoreView;) V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object; -> <init>() V
    iput-object p1, p0, Lshadertoy/app/ShadersListener; -> adapter: Landroid/widget/BaseAdapter;
    iput-object p2, p0, Lshadertoy/app/ShadersListener; -> loadMoreView: Lshadertoy/app/LoadMoreView;
    return-void
.end method

# overrides
.method public run() V
    .locals 2

    # notify adapter
    iget-object v0, p0, Lshadertoy/app/ShadersListener; -> adapter: Landroid/widget/BaseAdapter;
    invoke-virtual {v0}, Landroid/widget/BaseAdapter; -> notifyDataSetChanged() V

    # hide progress
    iget-object v0, p0, Lshadertoy/app/ShadersListener; -> loadMoreView: Lshadertoy/app/LoadMoreView;
    const/4 v1, 0
    invoke-virtual {v0, v1}, Lshadertoy/app/LoadMoreView; -> setIsInProgress(Z) V

    return-void
.end method
