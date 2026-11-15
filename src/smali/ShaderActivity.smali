.class public Lshadertoy/app/ShaderActivity;
.super Landroid/app/Activity;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/app/Activity; -> <init>()V
    return-void
.end method

# overrides
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity; -> onCreate(Landroid/os/Bundle;)V

    # set theme
    const v0, 0x0103022e # Theme_Material_NoActionBar
    invoke-virtual {p0, v0}, Landroid/app/Activity; -> setTheme(I) V

    return-void
.end method
