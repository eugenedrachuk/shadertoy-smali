.class public Lshadertoy/app/MainActivity;
.super Landroid/app/Activity;
.implements Landroid/widget/AdapterView$OnItemClickListener;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity; -> <init>()V
    return-void
.end method

# overrides
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    invoke-super {p0, p1}, Landroid/app/Activity; -> onCreate(Landroid/os/Bundle;)V

    # set theme
    const v0, 0x01030224 # Theme_Material
    invoke-virtual {p0, v0}, Landroid/app/Activity; -> setTheme(I) V

    # create FrameLayout and set it as content view
    new-instance v0, Landroid/widget/FrameLayout;
    invoke-direct {v0, p0}, Landroid/widget/FrameLayout; -> <init>(Landroid/content/Context;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity; -> setContentView(Landroid/view/View;)V

    # create ListView and set it as FrameLayout child; set item click listener
    new-instance v1, Landroid/widget/ListView;
    invoke-direct {v1, p0}, Landroid/widget/ListView; -> <init>(Landroid/content/Context;)V
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout; -> addView(Landroid/view/View;)V
    invoke-virtual {v1, p0}, Landroid/widget/ListView; -> setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;) V

    # create WebView and set it as FrameLayout child
    new-instance v2, Landroid/webkit/WebView;
    invoke-direct {v2, p0}, Landroid/webkit/WebView; -> <init>(Landroid/content/Context;)V
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout; -> addView(Landroid/view/View;)V

    # create ListView adapter and set it to the ListView
    new-instance v3, Lshadertoy/app/ShadersAdapter;
    invoke-direct {v3}, Lshadertoy/app/ShadersAdapter; -> <init>()V
    invoke-virtual {v1, v3}, Landroid/widget/ListView; -> setAdapter(Landroid/widget/ListAdapter;) V

    # create shaders listener and set it to the repo
    new-instance v4, Lshadertoy/app/ShadersListener;
    invoke-direct {v4, v3}, Lshadertoy/app/ShadersListener; -> <init>(Landroid/widget/BaseAdapter;) V
    sput-object v4, Lshadertoy/app/ShadersRepository; -> LISTENER: Ljava/lang/Runnable;

    if-nez p1, :isRecreated
    const/4 v4, 0
    goto :initialize_client

    :isRecreated
    const/4 v4, 1

    :initialize_client
    invoke-static {v2, v4}, Lshadertoy/app/ShaderToyWebViewClient; -> initialize(Landroid/webkit/WebView; Z)V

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
