.class public Lshadertoy/app/ParseGShadersUseCase;
.super Ljava/lang/Object;

.field private static final GSHADERS_PATTERN: Ljava/util/regex/Pattern;
.field private static final UI_HANDLER: Landroid/os/Handler;

.method static constructor <clinit>()V
    .locals 2

    # init gShaders pattern
    const-string v0, "\\bgShaders\\s*=\\s*\\[" # /\bgShaders\s*=\s*\[/
    invoke-static {v0}, Ljava/util/regex/Pattern; -> compile(Ljava/lang/String;) Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lshadertoy/app/ParseGShadersUseCase; -> GSHADERS_PATTERN: Ljava/util/regex/Pattern;

    # init UI handler
    new-instance v0, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper; -> getMainLooper() Landroid/os/Looper;
    move-result-object v1
    invoke-direct {v0, v1}, Landroid/os/Handler; -> <init>(Landroid/os/Looper;) V
    sput-object v0, Lshadertoy/app/ParseGShadersUseCase; -> UI_HANDLER: Landroid/os/Handler;

    return-void
.end method

# html: String, client: ShaderToyWebClient
.method public static execute(Ljava/lang/String; Lshadertoy/app/ShaderToyWebViewClient;) Z
    .locals 3

    # if null or empty return false
    if-eqz p0, :return_false
    invoke-virtual {p0}, Ljava/lang/String; -> isEmpty()Z
    move-result v0
    if-nez v0, :return_false

    # create Matcher
    sget-object v0, Lshadertoy/app/ParseGShadersUseCase; -> GSHADERS_PATTERN: Ljava/util/regex/Pattern;
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern; -> matcher(Ljava/lang/CharSequence;) Ljava/util/regex/Matcher;
    move-result-object v0

    # check if has gShaders
    invoke-virtual {v0}, Ljava/util/regex/Matcher; -> find()Z
    move-result v1
    if-eqz v1, :return_false

    # get index of '['
    invoke-virtual {v0}, Ljava/util/regex/Matcher; -> end()I
    move-result v0
    add-int/lit8 v0, v0, -1

    # string starts with '['
    invoke-virtual {p0, v0}, Ljava/lang/String; -> substring(I) Ljava/lang/String;
    move-result-object v1

    :parsing_try_begin

        # create JSONArray with the string starting with '[' (start of the gShaders array)
        new-instance v0, Lorg/json/JSONArray;
        invoke-direct {v0, v1}, Lorg/json/JSONArray; -> <init>(Ljava/lang/String;)V

        # parse shader ids from the JSONArray
        invoke-static {v0}, Lshadertoy/app/ParseGShadersUseCase; -> parseShaderIds(Lorg/json/JSONArray;) Ljava/util/List;
        move-result-object v0

        # log parsed shader ids
        invoke-virtual {v0}, Ljava/lang/Object; -> toString() Ljava/lang/String;
        move-result-object v1
        const-string v2, "PARSE_GSHADERS"
        invoke-static {v2, v1}, Landroid/util/Log; -> d(Ljava/lang/String; Ljava/lang/String;)I

        # post request on UI thread #
        new-instance v1, Lshadertoy/app/RunLoadShadersByIds;
        invoke-direct {v1, p1, v0}, Lshadertoy/app/RunLoadShadersByIds;
        -> <init>(Lshadertoy/app/ShaderToyWebViewClient; Ljava/util/List;) V

        sget-object v0, Lshadertoy/app/ParseGShadersUseCase; -> UI_HANDLER: Landroid/os/Handler;
        invoke-virtual {v0, v1}, Landroid/os/Handler; -> post(Ljava/lang/Runnable;) Z
        #############################

    :parsing_try_end
    .catch Ljava/lang/Exception; { :parsing_try_begin .. :parsing_try_end } :parsing_catch

    # return true
    const/4 v0, 1

    :exit
    return v0

    :return_false
    const/4 v0, 0
    goto :exit

    :parsing_catch
    move-exception v2
    const-string v0, "PARSE_GSHADERS"
    const-string v1, "Failed to parse gShaders"
    invoke-static {v0, v1, v2}, Landroid/util/Log; -> e(Ljava/lang/String; Ljava/lang/String; Ljava/lang/Throwable;)I
    goto :return_false

.end method

.method private static parseShaderIds(Lorg/json/JSONArray;) Ljava/util/List;
    .locals 6

    invoke-virtual {p0}, Lorg/json/JSONArray; -> length()I
    move-result v0

    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2, v0}, Ljava/util/ArrayList; -> <init>(I)V

    const/4 v1, 0
    :cycle_begin
        :cycle_try_begin

        # get shader JSONObject
        invoke-virtual {p0, v1}, Lorg/json/JSONArray; -> get(I) Ljava/lang/Object;
        move-result-object v3
        check-cast v3, Lorg/json/JSONObject;

        # get info JSONObject
        const-string v4, "info"
        invoke-virtual {v3, v4}, Lorg/json/JSONObject; -> get(Ljava/lang/String;) Ljava/lang/Object;
        move-result-object v3
        check-cast v3, Lorg/json/JSONObject;

        # get shader id from the info object and add it to the list
        const-string v4, "id"
        invoke-virtual {v3, v4}, Lorg/json/JSONObject; -> getString(Ljava/lang/String;) Ljava/lang/String;
        move-result-object v3
        invoke-virtual {v2, v3}, Ljava/util/ArrayList; -> add(Ljava/lang/Object;)Z

        :cycle_try_end
        .catch Ljava/lang/Exception; { :cycle_try_begin .. :cycle_try_end } :cycle_try_handler

    add-int/lit8 v1, v1, 1
    if-lt v1, v0, :cycle_begin

    return-object v2

    :cycle_try_handler
    move-exception v3
    const-string v4, "PARSE_GSHADERS"
    const-string v5, "Failed to parse shader id"
    invoke-static {v4, v5, v3}, Landroid/util/Log; -> e(Ljava/lang/String; Ljava/lang/String; Ljava/lang/Throwable;)I
    goto :cycle_try_end
.end method
