.class public Lshadertoy/app/AppendShadersUseCase;
.super Ljava/lang/Object;

.field private static final GSHADERS_PATTERN: Ljava/util/regex/Pattern;

.method static constructor <clinit>()V
    .locals 1

    const-string v0, "\\bgShaders\\s*=\\s*\\[" # /\bgShaders\s*=\s*\[/
    invoke-static {v0}, Ljava/util/regex/Pattern; -> compile(Ljava/lang/String;) Ljava/util/regex/Pattern;
    move-result-object v0
    sput-object v0, Lshadertoy/app/AppendShadersUseCase; -> GSHADERS_PATTERN: Ljava/util/regex/Pattern;

    return-void
.end method

# html: String
.method public static execute(Ljava/lang/String;) Z
    .locals 4

    const-class v3, Lshadertoy/app/AppendShadersUseCase;
    monitor-enter v3
    :synchronized_begin

    # if null or empty return false
    if-eqz p0, :return_false
    invoke-virtual {p0}, Ljava/lang/String; -> isEmpty()Z
    move-result v0
    if-nez v0, :return_false

    # create Matcher
    sget-object v0, Lshadertoy/app/AppendShadersUseCase; -> GSHADERS_PATTERN: Ljava/util/regex/Pattern;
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

        # parse the JSONArray and add Shaders to the ShadersRepository
        invoke-static {v0}, Lshadertoy/app/AppendShadersUseCase; -> parseShaders(Lorg/json/JSONArray;) Ljava/util/List;
        move-result-object v0
        invoke-static {v0}, Lshadertoy/app/ShadersRepository; -> addShaders(Ljava/util/List;)V

        # log appended shaders
        invoke-virtual {v0}, Ljava/lang/Object; -> toString() Ljava/lang/String;
        move-result-object v1
        const-string v0, "APPEND_SHADERS"
        invoke-static {v0, v1}, Landroid/util/Log; -> d(Ljava/lang/String; Ljava/lang/String;)I
    :parsing_try_end
    .catch Ljava/lang/Exception; { :parsing_try_begin .. :parsing_try_end } :parsing_catch

    # return true
    const/4 v0, 1

    :exit
    monitor-exit v3
    return v0

    :return_false
    const/4 v0, 0
    goto :exit

    :parsing_catch
    move-exception v2
    const-string v0, "APPEND_SHADERS"
    const-string v1, "Failed to parse gShaders"
    invoke-static {v0, v1, v2}, Landroid/util/Log; -> e(Ljava/lang/String; Ljava/lang/String; Ljava/lang/Throwable;)I
    goto :return_false

    :synchronized_handler
    move-exception v0
    monitor-exit v3
    :synchronized_end
    .catchall { :synchronized_begin .. :synchronized_end } :synchronized_handler
    throw v0
.end method

.method private static parseShaders(Lorg/json/JSONArray;) Ljava/util/List;
    .locals 4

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

        # parse single shader and add it to the list
        invoke-static {v3}, Lshadertoy/app/AppendShadersUseCase; -> parseSingleShader(Lorg/json/JSONObject;) Lshadertoy/app/Shader;
        move-result-object v3
        if-eqz v3, :cycle_try_end
        invoke-virtual {v2, v3}, Ljava/util/ArrayList; -> add(Ljava/lang/Object;)Z

        :cycle_try_end
        .catch Ljava/lang/Exception; { :cycle_try_begin .. :cycle_try_end } :cycle_try_end

    add-int/lit8 v1, v1, 1
    if-lt v1, v0, :cycle_begin

    return-object v2
.end method

.method private static parseSingleShader(Lorg/json/JSONObject;) Lshadertoy/app/Shader;
    .locals 11

    # v0     tmp var
    # v1     tmp var2
    # v2     id         : Ljava/lang/String;
    # v3     name       : Ljava/lang/String;
    # v4     username   : Ljava/lang/String;
    # v5     description: Ljava/lang/String;
    # v6     code       : Ljava/lang/String;
    # v7     likes      : I
    # v8     views      : I
    # v9-v10 longId     : J

    # parse the code field; return null if it's null or empty
    invoke-static {p0}, Lshadertoy/app/AppendShadersUseCase; -> parseCode(Lorg/json/JSONObject;) Ljava/lang/String;
    move-result-object v6
    if-eqz v6, :return_null
    invoke-virtual {v6}, Ljava/lang/String; -> isEmpty()Z
    move-result v0
    if-nez v0, :return_null

    # get info JSONObject
    const-string v0, "info"
    invoke-virtual {p0, v0}, Lorg/json/JSONObject; -> get(Ljava/lang/String;) Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lorg/json/JSONObject;

    const-string v0, "id"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> getString(Ljava/lang/String;) Ljava/lang/String;
    move-result-object v2

    const-string v0, "name"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> optString(Ljava/lang/String;) Ljava/lang/String;
    move-result-object v3

    const-string v0, "username"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> optString(Ljava/lang/String;) Ljava/lang/String;
    move-result-object v4

    const-string v0, "description"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> optString(Ljava/lang/String;) Ljava/lang/String;
    move-result-object v5

    const-string v0, "likes"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> optInt(Ljava/lang/String;) I
    move-result v7

    const-string v0, "viewed"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> optInt(Ljava/lang/String;) I
    move-result v8

    # get longId
    invoke-static {v2}, Lshadertoy/app/AppendShadersUseCase; -> getLongId(Ljava/lang/String;) J
    move-result-wide v9

    new-instance v1, Lshadertoy/app/Shader;
    invoke-direct/range {v1 .. v10}, Lshadertoy/app/Shader; -> <init>(
        Ljava/lang/String; # id
        Ljava/lang/String; # name
        Ljava/lang/String; # username
        Ljava/lang/String; # description
        Ljava/lang/String; # code
        I                  # likes
        I                  # views
        J                  # longId
    )V
    return-object v1

    :return_null
    const/4 v0, 0
    return-object v0
.end method

.method private static parseCode(Lorg/json/JSONObject;) Ljava/lang/String;
    .locals 3

    # get renderpass JSONArray
    const-string v0, "renderpass"
    invoke-virtual {p0, v0}, Lorg/json/JSONObject; -> get(Ljava/lang/String;) Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lorg/json/JSONArray;

    # verify there is only 1 renderpass
    invoke-virtual {v1}, Lorg/json/JSONArray; -> length()I
    move-result v0
    const/4 v2, 1
    if-ne v0, v2, :return_null

    # get the renderpass JSONObject
    const/4 v0, 0
    invoke-virtual {v1, v0}, Lorg/json/JSONArray; -> get(I) Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lorg/json/JSONObject;

    # verify its type is image
    const-string v0, "type"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> get(Ljava/lang/String;) Ljava/lang/Object;
    move-result-object v0
    const-string v2, "image"
    invoke-virtual {v2, v0}, Ljava/lang/Object; -> equals(Ljava/lang/Object;) Z
    move-result v0
    if-eqz v0, :return_null

    # verify it has no input #
    const-string v0, "inputs"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> get(Ljava/lang/String;) Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray; -> length()I
    move-result v0
    if-nez v0, :return_null
    ##########################

    # get code
    const-string v0, "code"
    invoke-virtual {v1, v0}, Lorg/json/JSONObject; -> get(Ljava/lang/String;) Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    return-object v0

    :return_null
    const/4 v0, 0
    return-object v0
.end method

# id: String
.method private static getLongId(Ljava/lang/String;) J
    .locals 2

    # init 8 bytes `dst: ByteBuffer`
    const/16 v0, 8
    invoke-static {v0}, Ljava/nio/ByteBuffer; -> allocateDirect(I) Ljava/nio/ByteBuffer;
    move-result-object v1
    sget-object v0, Ljava/nio/ByteOrder; -> LITTLE_ENDIAN: Ljava/nio/ByteOrder;
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer; -> order(Ljava/nio/ByteOrder;) Ljava/nio/ByteBuffer;

    # decode base64 bytes (it's usually 3 bytes based on my experiments)
    const/4 v0, 0
    invoke-static {p0, v0}, Landroid/util/Base64; -> decode(Ljava/lang/String; I) [B
    move-result-object v0

    # put bytes to the buffer and read long from the buffer start
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer; -> put([B) Ljava/nio/ByteBuffer;
    const/4 v0, 0
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer; -> getLong(I) J
    move-result-wide v0
    return-wide v0
.end method
