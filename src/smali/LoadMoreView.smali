.class public Lshadertoy/app/LoadMoreView;
.super Landroid/widget/FrameLayout;

.field public final button: Landroid/widget/Button;
.field public final progressBar: Landroid/widget/ProgressBar;

.method public constructor <init>(Landroid/content/Context;) V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout; -> <init>(Landroid/content/Context;) V

    # create "load more" button and init it #
    new-instance v0, Landroid/widget/Button;
    invoke-direct {v0, p1}, Landroid/widget/Button; -> <init>(Landroid/content/Context;) V

    const-string v1, "Load more"
    invoke-virtual {v0, v1}, Landroid/widget/Button; -> setText(Ljava/lang/CharSequence;) V

    iput-object v0, p0, Lshadertoy/app/LoadMoreView; -> button: Landroid/widget/Button;
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup; -> addView(Landroid/view/View;) V
    #########################################

    # create progress bar and init it #
    new-instance v0, Landroid/widget/ProgressBar;
    invoke-direct {v0, p1}, Landroid/widget/ProgressBar; -> <init>(Landroid/content/Context;) V

    iput-object v0, p0, Lshadertoy/app/LoadMoreView; -> progressBar: Landroid/widget/ProgressBar;
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup; -> addView(Landroid/view/View;) V
    #########################################

    const/4 v0, 0
    invoke-virtual {p0, v0}, Lshadertoy/app/LoadMoreView; -> setIsInProgress(Z) V

    return-void
.end method

.method public setIsInProgress(Z) V
    .locals 3

    # 0 - VISIBLE 4 - INVISIBLE, 8 - GONE
    if-eqz p1, :no_progress
        const/4 v1, 4
        const/4 v2, 0
        goto :set_visibility
    :no_progress
        const/4 v1, 0
        const/4 v2, 4

    :set_visibility
    iget-object v0, p0, Lshadertoy/app/LoadMoreView; -> button: Landroid/widget/Button;
    invoke-virtual {v0, v1}, Landroid/view/View; -> setVisibility(I) V

    iget-object v0, p0, Lshadertoy/app/LoadMoreView; -> progressBar: Landroid/widget/ProgressBar;
    invoke-virtual {v0, v2}, Landroid/view/View; -> setVisibility(I) V

    return-void
.end method

# override
.method public setOnClickListener(Landroid/view/View$OnClickListener;) V
    .locals 1

    iget-object v0, p0, Lshadertoy/app/LoadMoreView; -> button: Landroid/widget/Button;
    invoke-virtual {v0, p1}, Landroid/view/View; -> setOnClickListener(Landroid/view/View$OnClickListener;) V

    return-void
.end method
