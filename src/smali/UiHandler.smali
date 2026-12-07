.class public Lshadertoy/app/UiHandler;
.super Ljava/lang/Object;

.field public static final INSTANCE: Landroid/os/Handler;

.method static constructor <clinit>()V
    .locals 2

    # init UI handler
    new-instance v0, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper; -> getMainLooper() Landroid/os/Looper;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/os/Handler; -> <init>(Landroid/os/Looper;) V
    sput-object v0, Lshadertoy/app/UiHandler; -> INSTANCE: Landroid/os/Handler;

    return-void
.end method

.method static post(Ljava/lang/Runnable;) Z
    .locals 1

    sget-object v0, Lshadertoy/app/UiHandler; -> INSTANCE: Landroid/os/Handler;
    invoke-virtual {v0, p0}, Landroid/os/Handler; -> post(Ljava/lang/Runnable;) Z
    move-result v0

    return v0
.end method

