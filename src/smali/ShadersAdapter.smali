.class public Lshadertoy/app/ShadersAdapter;
.super Landroid/widget/BaseAdapter;

.field public static final NAME_ID       : I
.field public static final USERNAME_ID   : I
.field public static final DESCRIPTION_ID: I
.field public static final MISC_ID       : I

.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Landroid/view/View; -> generateViewId() I
    move-result v0
    sput v0, Lshadertoy/app/ShadersAdapter; -> NAME_ID: I

    invoke-static {}, Landroid/view/View; -> generateViewId() I
    move-result v0
    sput v0, Lshadertoy/app/ShadersAdapter; -> USERNAME_ID: I

    invoke-static {}, Landroid/view/View; -> generateViewId() I
    move-result v0
    sput v0, Lshadertoy/app/ShadersAdapter; -> DESCRIPTION_ID: I

    invoke-static {}, Landroid/view/View; -> generateViewId() I
    move-result v0
    sput v0, Lshadertoy/app/ShadersAdapter; -> MISC_ID: I

    return-void
.end method

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/widget/BaseAdapter; -> <init>()V
    return-void
.end method

# override
.method public getView(
    I                        # position: Int
    Landroid/view/View;      # convertView: View?
    Landroid/view/ViewGroup; # parent: ViewGroup
) Landroid/view/View;
    .locals 3

    # create view if convertView is null
    if-nez p2, :view_created
    invoke-virtual {p3}, Landroid/view/View; -> getContext() Landroid/content/Context;
    move-result-object v0
    invoke-static {v0}, Lshadertoy/app/ShadersAdapter; -> createView(Landroid/content/Context;) Landroid/view/View;
    move-result-object p2
    :view_created

    # get shader at requested position
    sget-object v0, Lshadertoy/app/ShadersRepository; -> SHADERS: Ljava/util/List;
    invoke-interface {v0, p1}, Ljava/util/List; -> get(I) Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lshadertoy/app/Shader;

    # set shader.name to the text view
    sget v0, Lshadertoy/app/ShadersAdapter; -> NAME_ID: I
    invoke-virtual {p2, v0}, Landroid/view/View; -> findViewById(I) Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iget-object v1, v2, Lshadertoy/app/Shader; -> name: Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView; -> setText(Ljava/lang/CharSequence;) V

    # set shader.username to the text view
    sget v0, Lshadertoy/app/ShadersAdapter; -> USERNAME_ID: I
    invoke-virtual {p2, v0}, Landroid/view/View; -> findViewById(I) Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iget-object v1, v2, Lshadertoy/app/Shader; -> username: Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView; -> setText(Ljava/lang/CharSequence;) V

    # set shader.description to the text view
    sget v0, Lshadertoy/app/ShadersAdapter; -> DESCRIPTION_ID: I
    invoke-virtual {p2, v0}, Landroid/view/View; -> findViewById(I) Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iget-object v1, v2, Lshadertoy/app/Shader; -> description: Ljava/lang/String;
    invoke-virtual {v0, v1}, Landroid/widget/TextView; -> setText(Ljava/lang/CharSequence;) V

    # build the misc string
    # "♥ ${shader.likes}   👁 ${shader.views}"
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder; -> <init>()V

        const-string v1, "♥ "
        invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

        iget v1, v2, Lshadertoy/app/Shader; -> likes: I
        invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(I) Ljava/lang/StringBuilder;

        const-string v1, "   👁 "
        invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

        iget v1, v2, Lshadertoy/app/Shader; -> views: I
        invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(I) Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder; -> toString() Ljava/lang/String;
    move-result-object v1

    # set the misc string to the text view
    sget v0, Lshadertoy/app/ShadersAdapter; -> MISC_ID: I
    invoke-virtual {p2, v0}, Landroid/view/View; -> findViewById(I) Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual {v0, v1}, Landroid/widget/TextView; -> setText(Ljava/lang/CharSequence;) V

    return-object p2
.end method

.method private static createView(Landroid/content/Context;) Landroid/view/View;
    .locals 3

    # init LinearLayout
    new-instance v2, Landroid/widget/LinearLayout;
    invoke-direct {v2, p0}, Landroid/widget/LinearLayout; -> <init>(Landroid/content/Context;) V
    const/4 v0, 1 # VERTICAL
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout; -> setOrientation(I) V

    # init NAME text view and add it to the LinearLayout
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView; -> <init>(Landroid/content/Context;) V
    sget v0, Lshadertoy/app/ShadersAdapter; -> NAME_ID: I
    invoke-virtual {v1, v0}, Landroid/view/View; -> setId(I) V
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout; -> addView(Landroid/view/View;) V

    # init USERNAME text view and add it to the LinearLayout
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView; -> <init>(Landroid/content/Context;) V
    sget v0, Lshadertoy/app/ShadersAdapter; -> USERNAME_ID: I
    invoke-virtual {v1, v0}, Landroid/view/View; -> setId(I) V
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout; -> addView(Landroid/view/View;) V

    # init DESCRIPTION text view and add it to the LinearLayout
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView; -> <init>(Landroid/content/Context;) V
    sget v0, Lshadertoy/app/ShadersAdapter; -> DESCRIPTION_ID: I
    invoke-virtual {v1, v0}, Landroid/view/View; -> setId(I) V
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout; -> addView(Landroid/view/View;) V

    # init MISC text view and add it to the LinearLayout
    new-instance v1, Landroid/widget/TextView;
    invoke-direct {v1, p0}, Landroid/widget/TextView; -> <init>(Landroid/content/Context;) V
    sget v0, Lshadertoy/app/ShadersAdapter; -> MISC_ID: I
    invoke-virtual {v1, v0}, Landroid/view/View; -> setId(I) V
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout; -> addView(Landroid/view/View;) V

    return-object v2
.end method

# override
.method public getItemId(I) J
    .locals 2

    # get shader at requested position
    sget-object v0, Lshadertoy/app/ShadersRepository; -> SHADERS: Ljava/util/List;
    invoke-interface {v0, p1}, Ljava/util/List; -> get(I) Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lshadertoy/app/Shader;

    # return longId
    iget-wide v0, v0, Lshadertoy/app/Shader; -> longId: J
    return-wide v0
.end method

# override
.method public getCount() I
    .locals 1
    sget-object v0, Lshadertoy/app/ShadersRepository; -> SHADERS: Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List; -> size()I
    move-result v0
    return v0
.end method

# override
.method public hasStableIds() Z
    .locals 1
    const/4 v0, 1
    return v0
.end method

# override
.method public getItem(I) Ljava/lang/Object;
    .locals 1
    const/4 v0, 0
    return-object v0
.end method

# override
.method public isEnabled(I) Z
    .locals 1
    const/4 v0, 1
    return v0
.end method

# override
.method public areAllItemsEnabled() Z
    .locals 1
    const/4 v0, 1
    return v0
.end method
