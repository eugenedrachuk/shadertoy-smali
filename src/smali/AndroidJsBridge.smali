.class public Lshadertoy/app/AndroidJsBridge;
.super Ljava/lang/Object;

.field public final client: Lshadertoy/app/ShaderToyWebViewClient;

.method public constructor <init>(Lshadertoy/app/ShaderToyWebViewClient;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object; -> <init>()V
    iput-object p1, p0, Lshadertoy/app/AndroidJsBridge; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    return-void
.end method

.method public onLoadShadersFromResult(Ljava/lang/String;)V
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    .locals 1

    # execute ParseGShadersUseCase
    iget-object v0, p0, Lshadertoy/app/AndroidJsBridge; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    invoke-static {p1, v0}, Lshadertoy/app/ParseGShadersUseCase;
    -> execute(Ljava/lang/String; Lshadertoy/app/ShaderToyWebViewClient;) Z
    move-result v0

    if-nez v0, :skip_reload

    iget-object v0, p0, Lshadertoy/app/AndroidJsBridge; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    invoke-virtual {v0}, Lshadertoy/app/ShaderToyWebViewClient; -> loadPage() V

    :skip_reload

    return-void
.end method

.method public onLoadShadersByIdsResult(Ljava/lang/String;)V
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    .locals 1

    invoke-static {p1}, Lshadertoy/app/AppendShadersUseCase; -> execute(Ljava/lang/String;) Z
    move-result v0

    if-nez v0, :skip_reload

    iget-object v0, p0, Lshadertoy/app/AndroidJsBridge; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    invoke-virtual {v0}, Lshadertoy/app/ShaderToyWebViewClient; -> loadPage() V

    :skip_reload

    return-void
.end method
