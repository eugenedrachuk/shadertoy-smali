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
    .locals 3

    # execute ParseGShadersUseCase
    iget-object v0, p0, Lshadertoy/app/AndroidJsBridge; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    invoke-static {p1, v0}, Lshadertoy/app/ParseGShadersUseCase; -> execute(
        Ljava/lang/String;
        Lshadertoy/app/ShaderToyWebViewClient;
    ) Z
    move-result v0
    if-nez v0, :exit

    # post client.onFailure() call on UiHandler
    new-instance v0, Lshadertoy/app/RunWebViewClientResult;
    iget-object v1, p0, Lshadertoy/app/AndroidJsBridge; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    const/4 v2, 0
    invoke-direct {v0, v1, v2}, Lshadertoy/app/RunWebViewClientResult; -> <init>(Lshadertoy/app/ShaderToyWebViewClient; Z) V
    invoke-static {v0}, Lshadertoy/app/UiHandler; -> post(Ljava/lang/Runnable;) Z

    :exit
    return-void
.end method

.method public onLoadShadersByIdsResult(Ljava/lang/String;)V
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation
    .locals 3

    invoke-static {p1}, Lshadertoy/app/AppendShadersUseCase; -> execute(Ljava/lang/String;) Z
    move-result v2

    # call onSucess/onFailure on UiHandler
    new-instance v0, Lshadertoy/app/RunWebViewClientResult;
    iget-object v1, p0, Lshadertoy/app/AndroidJsBridge; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    invoke-direct {v0, v1, v2}, Lshadertoy/app/RunWebViewClientResult; -> <init>(Lshadertoy/app/ShaderToyWebViewClient; Z) V
    invoke-static {v0}, Lshadertoy/app/UiHandler; -> post(Ljava/lang/Runnable;) Z

    :exit
    return-void
.end method
