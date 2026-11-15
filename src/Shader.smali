.class public Lshadertoy/app/Shader;
.super Ljava/lang/Object;

.field public final id         : Ljava/lang/String;
.field public final name       : Ljava/lang/String;
.field public final username   : Ljava/lang/String;
.field public final description: Ljava/lang/String;
.field public final code       : Ljava/lang/String;
.field public final likes      : I
.field public final views      : I
.field public final longId     : J

.method public constructor <init>(
    Ljava/lang/String; # id
    Ljava/lang/String; # name
    Ljava/lang/String; # username
    Ljava/lang/String; # description
    Ljava/lang/String; # code
    I                  # likes
    I                  # views
    J                  # longId
)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object; -> <init>()V

    iput-object p1, p0, Lshadertoy/app/Shader; -> id         : Ljava/lang/String;
    iput-object p2, p0, Lshadertoy/app/Shader; -> name       : Ljava/lang/String;
    iput-object p3, p0, Lshadertoy/app/Shader; -> username   : Ljava/lang/String;
    iput-object p4, p0, Lshadertoy/app/Shader; -> description: Ljava/lang/String;
    iput-object p5, p0, Lshadertoy/app/Shader; -> code       : Ljava/lang/String;
    iput        p6, p0, Lshadertoy/app/Shader; -> likes      : I
    iput        p7, p0, Lshadertoy/app/Shader; -> views      : I
    iput-wide   p8, p0, Lshadertoy/app/Shader; -> longId     : J

    return-void
.end method

.method public toString() Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lshadertoy/app/Shader; -> id: Ljava/lang/String;

    # iget-wide v0, p0, Lshadertoy/app/Shader; -> longId: J
    # invoke-static {v0, v1}, Ljava/lang/String; -> valueOf(J) Ljava/lang/String;
    # move-result-object v0

    return-object v0
.end method
