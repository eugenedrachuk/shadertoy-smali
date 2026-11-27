.class public Lshadertoy/app/ShaderToySurfaceCallback;
.super Ljava/lang/Object;
.implements Landroid/view/SurfaceHolder$Callback;

.method public constructor <init>() V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object; -> <init>() V
    return-void
.end method

# overrides
.method public surfaceCreated(Landroid/view/SurfaceHolder;) V
    .locals 1

    invoke-interface {p1}, Landroid/view/SurfaceHolder; -> getSurface() Landroid/view/Surface;
    move-result-object v0
    invoke-static {v0}, Lshadertoy/app/ShaderToyLib; -> setSurface(Landroid/view/Surface;) V

    return-void
.end method

# overrides
.method public surfaceDestroyed(Landroid/view/SurfaceHolder;) V
    .locals 1

    const/4 v0, 0
    invoke-static {v0}, Lshadertoy/app/ShaderToyLib; -> setSurface(Landroid/view/Surface;) V

    return-void
.end method

# overrides
# SurfaceHolder holder, int format, int width, int height
.method public surfaceChanged(Landroid/view/SurfaceHolder;III) V
    .locals 0
    return-void
.end method
