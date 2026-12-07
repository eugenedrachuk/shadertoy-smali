.class public Lshadertoy/app/ShaderActivity;
.super Landroid/app/Activity;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity; -> <init>()V
    return-void
.end method

# overrides
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Landroid/app/Activity; -> onCreate(Landroid/os/Bundle;)V

    # set theme
    const v0, 0x0103022e # Theme_Material_NoActionBar
    invoke-virtual {p0, v0}, Landroid/app/Activity; -> setTheme(I) V

    # get shader longId
    invoke-virtual {p0}, Landroid/app/Activity; -> getIntent() Landroid/content/Intent;
    move-result-object v0
    const-string v1, "EXTRA_SHADER_LONG_ID"
    const-wide/16 v2, 0
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent; -> getLongExtra(Ljava/lang/String; J) J
    move-result-wide v0

    # get shader by longId; finish if it's not found
    invoke-static {v0, v1}, Lshadertoy/app/ShadersRepository; -> getShaderByLongId(J) Lshadertoy/app/Shader;
    move-result-object v0
    if-eqz v0, :finish

    # send shader code to libshadertoy
    iget-object v1, v0, Lshadertoy/app/Shader; -> code: Ljava/lang/String;
    invoke-static {v1}, Lshadertoy/app/ShaderToyLib; -> setShaderCode(Ljava/lang/String;) V

    # reset simulation used in shaders
    if-nez p1, :skip_reset_simulation
    invoke-static {}, Lshadertoy/app/ShaderToyLib; -> resetSimulation() V
    :skip_reset_simulation

    # create SurfaceView and set it as content view
    new-instance v0, Landroid/view/SurfaceView;
    invoke-direct {v0, p0}, Landroid/view/SurfaceView; -> <init>(Landroid/content/Context;) V
    invoke-virtual {p0, v0}, Landroid/app/Activity; -> setContentView(Landroid/view/View;) V

    # create touch listener and set it to the SurfaceView
    new-instance v1, Lshadertoy/app/ShaderTouchListener;
    invoke-direct {v1}, Lshadertoy/app/ShaderTouchListener; -> <init>() V
    invoke-virtual {v0, v1}, Landroid/view/View; -> setOnTouchListener(Landroid/view/View$OnTouchListener;) V

    # create surface callback and set it to the surface view holder
    new-instance v1, Lshadertoy/app/ShaderToySurfaceCallback;
    invoke-direct {v1}, Lshadertoy/app/ShaderToySurfaceCallback; -> <init>() V
    invoke-virtual {v0}, Landroid/view/SurfaceView; -> getHolder() Landroid/view/SurfaceHolder;
    move-result-object v0
    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder; -> addCallback(Landroid/view/SurfaceHolder$Callback;) V

    :exit
    return-void

    :finish
    invoke-virtual {p0}, Landroid/app/Activity; -> finish() V
    goto :exit
.end method
