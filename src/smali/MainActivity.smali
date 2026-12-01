.class public Lshadertoy/app/MainActivity;
.super Landroid/app/Activity;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;

.field public webViewClient: Lshadertoy/app/ShaderToyWebViewClient;
.field public loadMoreView: Lshadertoy/app/LoadMoreView;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity; -> <init>()V
    return-void
.end method

# overrides
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Activity; -> onCreate(Landroid/os/Bundle;)V

    # set theme
    const v0, 0x01030224 # Theme_Material
    invoke-virtual {p0, v0}, Landroid/app/Activity; -> setTheme(I) V

    # create FrameLayout and set it as content view
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct {v0, p0}, Landroid/widget/FrameLayout; -> <init>(Landroid/content/Context;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity; -> setContentView(Landroid/view/View;)V

    # create ListView, init it and set as FrameLayout child
    new-instance v1, Landroid/widget/ListView;
    invoke-direct {v1, p0}, Landroid/widget/ListView; -> <init>(Landroid/content/Context;)V
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout; -> addView(Landroid/view/View;)V
    invoke-direct {p0, v1}, Lshadertoy/app/MainActivity; -> initListView(Landroid/widget/ListView;) V

    # create WebView, init it and set as FrameLayout child
    new-instance v1, Landroid/webkit/WebView;
    invoke-direct {v1, p0}, Landroid/webkit/WebView; -> <init>(Landroid/content/Context;)V
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout; -> addView(Landroid/view/View;)V
    invoke-direct {p0, v1}, Lshadertoy/app/MainActivity; -> initWebView(Landroid/webkit/WebView;) V

    if-nez p1, :recreated
        # show initial progress
        iget-object v0, p0, Lshadertoy/app/MainActivity; -> loadMoreView: Lshadertoy/app/LoadMoreView;
        const/4 v1, 1
        invoke-virtual {v0, v1}, Lshadertoy/app/LoadMoreView; -> setIsInProgress(Z) V
    :recreated

    return-void
.end method

# overrides
.method protected onDestroy()V
    .locals 1
    invoke-super {p0}, Lshadertoy/app/MainActivity; -> onDestroy()V

    # clear shaders listener
    const/4 v0, 0
    sput-object v0, Lshadertoy/app/ShadersRepository; -> LISTENER: Ljava/lang/Runnable;

    return-void
.end method

# overrides
# parent: AdapterView<*>, view: View, position: Int, id: Long
.method public onItemClick(Landroid/widget/AdapterView; Landroid/view/View; I J) V
    .locals 0
    invoke-static {p0, p4, p5}, Lshadertoy/app/MainActivity; -> startShaderActivity(Landroid/content/Context; J) V
    return-void
.end method

# overrides
.method public onClick(Landroid/view/View;) V
    .locals 1

    # start loading
    iget-object v0, p0, Lshadertoy/app/MainActivity; -> webViewClient: Lshadertoy/app/ShaderToyWebViewClient;
    invoke-virtual {v0}, Lshadertoy/app/ShaderToyWebViewClient; -> loadShadersFromOffset() V

    return-void
.end method

.method private initListView(Landroid/widget/ListView;) V
    .locals 3

    invoke-virtual {p1, p0}, Landroid/widget/ListView; -> setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;) V

    # create ListView adapter and set it to the ListView
    new-instance v0, Lshadertoy/app/ShadersAdapter;
    invoke-direct {v0}, Lshadertoy/app/ShadersAdapter; -> <init>() V
    invoke-virtual {p1, v0}, Landroid/widget/ListView; -> setAdapter(Landroid/widget/ListAdapter;) V

    # create "load more" button and init it #
    new-instance v2, Lshadertoy/app/LoadMoreView;
    invoke-direct {v2, p0}, Lshadertoy/app/LoadMoreView; -> <init>(Landroid/content/Context;) V

    invoke-virtual {p1, v2}, Landroid/widget/ListView; -> addFooterView(Landroid/view/View;) V
    invoke-virtual {v2, p0}, Lshadertoy/app/LoadMoreView; -> setOnClickListener(Landroid/view/View$OnClickListener;) V
    iput-object v2, p0, Lshadertoy/app/MainActivity; -> loadMoreView: Lshadertoy/app/LoadMoreView;
    #########################################

    # create shaders listener and set it to the repo
    new-instance v1, Lshadertoy/app/ShadersListener;
    invoke-direct {v1, v0, v2}, Lshadertoy/app/ShadersListener; -> <init>(Landroid/widget/BaseAdapter;Lshadertoy/app/LoadMoreView;) V
    sput-object v1, Lshadertoy/app/ShadersRepository; -> LISTENER: Ljava/lang/Runnable;

    return-void
.end method

.method private initWebView(Landroid/webkit/WebView;) V
    .locals 1

    iget-object v0, p0, Lshadertoy/app/MainActivity; -> loadMoreView: Lshadertoy/app/LoadMoreView;
    invoke-static {p1, v0}, Lshadertoy/app/ShaderToyWebViewClient;
    -> initialize(Landroid/webkit/WebView; Lshadertoy/app/LoadMoreView;) Lshadertoy/app/ShaderToyWebViewClient;
    move-result-object v0
    iput-object v0, p0, Lshadertoy/app/MainActivity; -> webViewClient: Lshadertoy/app/ShaderToyWebViewClient;

    return-void
.end method

# context: Context, shaderLongId: Long
.method private static startShaderActivity(Landroid/content/Context; J) V
    .locals 2
    const-class v1, Lshadertoy/app/ShaderActivity;
    new-instance v0, Landroid/content/Intent;
    invoke-direct {v0, p0, v1}, Landroid/content/Intent; -> <init>(Landroid/content/Context; Ljava/lang/Class;) V

    const-string v1, "EXTRA_SHADER_LONG_ID"
    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent; -> putExtra(Ljava/lang/String; J) Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context; -> startActivity(Landroid/content/Intent;) V

    return-void
.end method
