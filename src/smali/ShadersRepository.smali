.class public Lshadertoy/app/ShadersRepository;
.super Ljava/lang/Object;

.field public static final SHADERS: Ljava/util/List;
.field public static final UI_HANDLER: Landroid/os/Handler;
.field public static volatile LISTENER: Ljava/lang/Runnable;

.method public static constructor <clinit>()V
    .locals 2

    # init SHADERS
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList; -> <init>()V
    sput-object v0, Lshadertoy/app/ShadersRepository; -> SHADERS: Ljava/util/List;

    # init UI_HANDLER
    invoke-static {}, Landroid/os/Looper; -> getMainLooper() Landroid/os/Looper;
    move-result-object v1
    new-instance v0, Landroid/os/Handler;
    invoke-direct {v0, v1}, Landroid/os/Handler; -> <init>(Landroid/os/Looper;)V
    sput-object v0, Lshadertoy/app/ShadersRepository; -> UI_HANDLER: Landroid/os/Handler;

    return-void
.end method

.method public static addShaders(Ljava/util/List;)V
    .locals 2

    # add shaders list to SHADERS
    sget-object v0, Lshadertoy/app/ShadersRepository; -> SHADERS: Ljava/util/List;
    invoke-interface {v0, p0}, Ljava/util/List; -> addAll(Ljava/util/Collection;)Z

    # invoke listener on UI_HANDLER
    sget-object v1, Lshadertoy/app/ShadersRepository; -> LISTENER: Ljava/lang/Runnable;
    if-eqz v1, :exit
    sget-object v0, Lshadertoy/app/ShadersRepository; -> UI_HANDLER: Landroid/os/Handler;
    invoke-virtual {v0, v1}, Landroid/os/Handler; -> post(Ljava/lang/Runnable;)Z

    :exit
    return-void
.end method

