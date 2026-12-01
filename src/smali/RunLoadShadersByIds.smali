.class public Lshadertoy/app/RunLoadShadersByIds;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field public final client: Lshadertoy/app/ShaderToyWebViewClient;
.field public final shaderIds: Ljava/util/List;

.method public constructor <init>(Lshadertoy/app/ShaderToyWebViewClient; Ljava/util/List;) V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object; -> <init>() V
    iput-object p1, p0, Lshadertoy/app/RunLoadShadersByIds; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    iput-object p2, p0, Lshadertoy/app/RunLoadShadersByIds; -> shaderIds: Ljava/util/List;
    return-void
.end method

# overrides
.method public run() V
    .locals 2

    iget-object v0, p0, Lshadertoy/app/RunLoadShadersByIds; -> client: Lshadertoy/app/ShaderToyWebViewClient;
    iget-object v1, p0, Lshadertoy/app/RunLoadShadersByIds; -> shaderIds: Ljava/util/List;
    invoke-virtual {v0, v1}, Lshadertoy/app/ShaderToyWebViewClient; -> loadShadersByIds(Ljava/util/List;) V

    return-void
.end method
