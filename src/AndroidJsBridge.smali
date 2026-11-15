.class public Lshadertoy/app/AndroidJsBridge;
.super Ljava/lang/Object;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object; -> <init>()V
    return-void
.end method

.method public onFetchResult(Ljava/lang/String;)V
    .locals 2

    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    invoke-static {p1}, Lshadertoy/app/AppendShadersUseCase; -> execute(Ljava/lang/String;)V

    return-void
.end method
