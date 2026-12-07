.class public Lshadertoy/app/ShaderToyLib;
.super Ljava/lang/Object;

.method public static constructor <clinit>() V
    .locals 1
    const-string v0, "shadertoy"
    invoke-static {v0}, Ljava/lang/System; -> loadLibrary(Ljava/lang/String;) V
    return-void
.end method

.method public static native setShaderCode(Ljava/lang/String;) V
.end method

.method public static native setSurface(Landroid/view/Surface;) V
.end method

.method public static native resetSimulation() V
.end method

.method public static native updateMouse(
    F # current_x
    F # current_y
    F # last_click_x
    F # last_click_y
    Z # is_pressed
    Z # is_clicked
) V
.end method
