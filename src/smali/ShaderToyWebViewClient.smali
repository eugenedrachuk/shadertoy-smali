.class public Lshadertoy/app/ShaderToyWebViewClient;
.super Landroid/webkit/WebViewClient;
.implements Landroid/webkit/WebView$FindListener;

.field private static loadOffset: I

.field private final webView: Landroid/webkit/WebView;
.field private final loadMoreView: Lshadertoy/app/LoadMoreView;
.field private final adapter: Landroid/widget/BaseAdapter;

.method public constructor <init>(Landroid/webkit/WebView; Lshadertoy/app/LoadMoreView; Landroid/widget/BaseAdapter;) V
    .locals 0
    invoke-direct {p0}, Landroid/webkit/WebViewClient; -> <init>()V
    iput-object p1, p0, Lshadertoy/app/ShaderToyWebViewClient; -> webView: Landroid/webkit/WebView;
    iput-object p2, p0, Lshadertoy/app/ShaderToyWebViewClient; -> loadMoreView: Lshadertoy/app/LoadMoreView;
    iput-object p3, p0, Lshadertoy/app/ShaderToyWebViewClient; -> adapter: Landroid/widget/BaseAdapter;
    return-void
.end method

.method public static initialize(
    Landroid/webkit/WebView;
    Lshadertoy/app/LoadMoreView;
    Landroid/widget/BaseAdapter;
) Lshadertoy/app/ShaderToyWebViewClient;
    .locals 3

    # hide WebView
    const/4 v0, 4 # 0 - VISIBLE 4 - INVISIBLE, 8 - GONE
    invoke-virtual {p0, v0}, Landroid/view/View; -> setVisibility(I)V

    # enable javascript
    invoke-virtual {p0}, Landroid/webkit/WebView; -> getSettings()Landroid/webkit/WebSettings;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings; -> setJavaScriptEnabled(Z)V

    # set ourselves to the WebView
    new-instance v0, Lshadertoy/app/ShaderToyWebViewClient;
    invoke-direct {v0, p0, p1, p2}, Lshadertoy/app/ShaderToyWebViewClient; -> <init>(
        Landroid/webkit/WebView;
        Lshadertoy/app/LoadMoreView;
        Landroid/widget/BaseAdapter;
    )V
    invoke-virtual {p0, v0}, Landroid/webkit/WebView; -> setWebViewClient(Landroid/webkit/WebViewClient;)V

    invoke-virtual {p0, v0}, Landroid/webkit/WebView; -> setFindListener(Landroid/webkit/WebView$FindListener;)V

    # inject AndroidBridge
    new-instance v1, Lshadertoy/app/AndroidJsBridge;
    invoke-direct {v1, v0}, Lshadertoy/app/AndroidJsBridge; -> <init>(Lshadertoy/app/ShaderToyWebViewClient;) V
    const-string v2, "AndroidBridge"
    invoke-virtual {p0, v1, v2}, Landroid/webkit/WebView; -> addJavascriptInterface(Ljava/lang/Object; Ljava/lang/String;)V

    invoke-virtual {v0}, Lshadertoy/app/ShaderToyWebViewClient; -> loadPage() V

    return-object v0
.end method

# load arbitrary lightweight page
.method public loadPage() V
    .locals 2

    iget-object v0, p0, Lshadertoy/app/ShaderToyWebViewClient; -> webView: Landroid/webkit/WebView;
    const-string v1, "https://www.shadertoy.com/about"
    invoke-virtual {v0, v1}, Landroid/webkit/WebView; -> loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView; Ljava/lang/String;)V
    .locals 1

    # hide WebView
    const/4 v0, 4 # 0 - VISIBLE 4 - INVISIBLE, 8 - GONE
    invoke-virtual {p1, v0}, Landroid/view/View; -> setVisibility(I)V

    # flush cookies
    invoke-static {}, Landroid/webkit/CookieManager; -> getInstance() Landroid/webkit/CookieManager;
    move-result-object v0
    invoke-virtual {v0}, Landroid/webkit/CookieManager; -> flush()V

    # if "About Shadertoy" is present we have passed Cloudflare
    const-string v0, "About Shadertoy"
    invoke-virtual {p1, v0}, Landroid/webkit/WebView; -> findAllAsync(Ljava/lang/String;)V

    return-void
.end method

#void onFindResultReceived (int activeMatchOrdinal, int numberOfMatches, boolean isDoneCounting)
.method public onFindResultReceived(IIZ)V
    .locals 2
    if-eqz p3, :exit

    if-gtz p2, :cloudflare_passed
    # show WebView
    iget-object v0, p0, Lshadertoy/app/ShaderToyWebViewClient; -> webView: Landroid/webkit/WebView;
    const/4 v1, 0 # 0 - VISIBLE 4 - INVISIBLE, 8 - GONE
    invoke-virtual {v0, v1}, Landroid/view/View; -> setVisibility(I)V
    goto :exit

    :cloudflare_passed

    # load initial page once
    sget v0, Lshadertoy/app/ShaderToyWebViewClient; -> loadOffset: I
    if-nez v0, :exit

    invoke-direct {p0, v0}, Lshadertoy/app/ShaderToyWebViewClient; -> loadShadersFrom(I) V

    :exit
    return-void
.end method

.method public loadShadersFromOffset() V
    .locals 2
    sget v0, Lshadertoy/app/ShaderToyWebViewClient; -> loadOffset: I
    invoke-direct {p0, v0}, Lshadertoy/app/ShaderToyWebViewClient; -> loadShadersFrom(I) V
    return-void
.end method

# shaderIds: List<String>
.method public loadShadersByIds(Ljava/util/List;) V
    .locals 3

    # prepare request json #
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct {v0}, Lorg/json/JSONObject; -> <init>() V

    new-instance v1, Lorg/json/JSONArray;
    invoke-direct {v1, p1}, Lorg/json/JSONArray; -> <init>(Ljava/util/Collection;) V

    const-string v2, "shaders"
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject; -> put(Ljava/lang/String; Ljava/lang/Object;) Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/Object; -> toString() Ljava/lang/String;
    move-result-object v2
    ########################

    # build script
    # (function() {
    #     const formData = new FormData();
    #     formData.append('s', '${json}');
    #     fetch('https://www.shadertoy.com/shadertoy', { method: 'POST', body: formData })
    #         .then(it => it.text())
    #         .then(it => AndroidBridge.onLoadShadersByIdsResult(it));
    # }());
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder; -> <init>()V

    const-string v1, "(function() { const formData = new FormData(); formData.append('s', '"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

    # append request json
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

    const-string v1, "'); fetch('https://www.shadertoy.com/shadertoy', { method: 'POST', body: formData }).then(it => it.text()).then(it => AndroidBridge.onLoadShadersByIdsResult(it)); }());"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder; -> toString() Ljava/lang/String;
    move-result-object v0
    #####################################################################################

    # log script
    const-string v1, "LOAD_SHADERS_BY_IDS"
    invoke-static {v1, v0}, Landroid/util/Log; -> d(Ljava/lang/String; Ljava/lang/String;)I

    # evaluate script
    iget-object v2, p0, Lshadertoy/app/ShaderToyWebViewClient; -> webView: Landroid/webkit/WebView;
    const/4 v1, 0
    invoke-virtual {v2, v0, v1}, Landroid/webkit/WebView; -> evaluateJavascript(Ljava/lang/String; Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method public onSuccess() V
    .locals 2

    # notify adapter
    iget-object v0, p0, Lshadertoy/app/ShaderToyWebViewClient; -> adapter: Landroid/widget/BaseAdapter;
    invoke-virtual {v0}, Landroid/widget/BaseAdapter; -> notifyDataSetChanged() V

    # hide progress
    iget-object v0, p0, Lshadertoy/app/ShaderToyWebViewClient; -> loadMoreView: Lshadertoy/app/LoadMoreView;
    const/4 v1, 0
    invoke-virtual {v0, v1}, Lshadertoy/app/LoadMoreView; -> setIsInProgress(Z) V

    # increase loadOffset by 12
    sget v0, Lshadertoy/app/ShaderToyWebViewClient; -> loadOffset: I
    add-int/lit8 v0, v0, 12
    sput v0, Lshadertoy/app/ShaderToyWebViewClient; -> loadOffset: I

    return-void
.end method

.method public onFailure() V
    .locals 3

    # hide progress
    iget-object v0, p0, Lshadertoy/app/ShaderToyWebViewClient; -> loadMoreView: Lshadertoy/app/LoadMoreView;
    const/4 v1, 0
    invoke-virtual {v0, v1}, Lshadertoy/app/LoadMoreView; -> setIsInProgress(Z) V


    # show failed toast #
    invoke-virtual {v0}, Landroid/view/View; -> getContext() Landroid/content/Context;
    move-result-object v0

    const-string v1, "Loading failed. Please try again later."
    const/4 v2, 1 # Toast.LENGTH_LONG
    invoke-static {v0, v1, v2}, Landroid/widget/Toast; -> makeText(
        Landroid/content/Context;
        Ljava/lang/CharSequence;
        I
    ) Landroid/widget/Toast;
    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast; -> show() V
    #####################

    return-void
.end method

# from: Int
.method private loadShadersFrom(I) V
    .locals 3

    # show progress
    iget-object v0, p0, Lshadertoy/app/ShaderToyWebViewClient; -> loadMoreView: Lshadertoy/app/LoadMoreView;
    const/4 v1, 1
    invoke-virtual {v0, v1}, Lshadertoy/app/LoadMoreView; -> setIsInProgress(Z) V

    # build script
    # fetch('https://www.shadertoy.com/results?query=&sort=hot&num=12&from=${from}')
    #     .then(it => it.text())))
    #     .then(it => AndroidBridge.onLoadShadersFromResult(it))
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder; -> <init>()V

    const-string v1, "fetch('https://www.shadertoy.com/results?query=&sort=hot&num=12&from="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder; -> append(I) Ljava/lang/StringBuilder;

    const-string v1, "').then(it => it.text()).then(it => AndroidBridge.onLoadShadersFromResult(it))"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder; -> toString() Ljava/lang/String;
    move-result-object v0
    #####################################################################################

    # log script
    const-string v1, "LOAD_SHADERS_FROM"
    invoke-static {v1, v0}, Landroid/util/Log; -> d(Ljava/lang/String; Ljava/lang/String;)I

    # evaluate script
    iget-object v2, p0, Lshadertoy/app/ShaderToyWebViewClient; -> webView: Landroid/webkit/WebView;
    const/4 v1, 0
    invoke-virtual {v2, v0, v1}, Landroid/webkit/WebView; -> evaluateJavascript(Ljava/lang/String; Landroid/webkit/ValueCallback;)V

    return-void
.end method
