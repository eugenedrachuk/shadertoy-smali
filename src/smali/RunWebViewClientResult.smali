.class public Lshadertoy/app/RunWebViewClientResult;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final client: Lshadertoy/app/ShaderToyWebViewClient;
.field private final success: Z

.method public constructor <init>(Lshadertoy/app/ShaderToyWebViewClient; Z) V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object; -> <init>() V
    iput-object  p1, p0, Lshadertoy/app/RunWebViewClientResult; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    iput-boolean p2, p0, Lshadertoy/app/RunWebViewClientResult; -> success: Z
    return-void
.end method

# overrides
.method public run() V
    .locals 2

    iget-object v0, p0, Lshadertoy/app/RunWebViewClientResult; -> client: Lshadertoy/app/ShaderToyWebViewClient;

    iget-boolean v1, p0, Lshadertoy/app/RunWebViewClientResult; -> success: Z
    if-eqz v1, :failure
        invoke-virtual {v0}, Lshadertoy/app/ShaderToyWebViewClient; -> onSuccess() V
        goto :exit
    :failure
        invoke-virtual {v0}, Lshadertoy/app/ShaderToyWebViewClient; -> onFailure() V

    :exit
    return-void
.end method
