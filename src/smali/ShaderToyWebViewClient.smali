.class public Lshadertoy/app/ShaderToyWebViewClient;
.super Landroid/webkit/WebViewClient;
.implements Landroid/webkit/WebView$FindListener;

.field public final webView: Landroid/webkit/WebView;
.field public static loadOffset: I

.method public constructor <init>(Landroid/webkit/WebView;) V
    .locals 0
    invoke-direct {p0}, Landroid/webkit/WebViewClient; -> <init>()V
    iput-object  p1, p0, Lshadertoy/app/ShaderToyWebViewClient; -> webView: Landroid/webkit/WebView;
    return-void
.end method

.method public static initialize(Landroid/webkit/WebView;) Lshadertoy/app/ShaderToyWebViewClient;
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
    invoke-direct {v0, p0}, Lshadertoy/app/ShaderToyWebViewClient; -> <init>(Landroid/webkit/WebView;)V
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
    sget v1, Lshadertoy/app/ShaderToyWebViewClient; -> loadOffset: I
    if-nez v1, :exit

    iget-object v0, p0, Lshadertoy/app/ShaderToyWebViewClient; -> webView: Landroid/webkit/WebView;
    invoke-static {v0, v1}, Lshadertoy/app/ShaderToyWebViewClient; -> loadShadersFrom(Landroid/webkit/WebView; I)V

    :exit
    return-void
.end method

.method public loadShadersFromOffset() V
    .locals 2
    iget-object v0, p0, Lshadertoy/app/ShaderToyWebViewClient; -> webView: Landroid/webkit/WebView;
    sget v1, Lshadertoy/app/ShaderToyWebViewClient; -> loadOffset: I
    invoke-static {v0, v1}, Lshadertoy/app/ShaderToyWebViewClient; -> loadShadersFrom(Landroid/webkit/WebView; I)V
    return-void
.end method

.method private static loadShadersFrom(Landroid/webkit/WebView; I)V
    .locals 2

    # build url
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder; -> <init>()V
    const-string v1, "https://www.shadertoy.com/results?query=&sort=love&num=12&from="
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder; -> append(I) Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder; -> toString() Ljava/lang/String;
    move-result-object v0

    invoke-static {p0, v0}, Lshadertoy/app/ShaderToyWebViewClient; -> fetch(Landroid/webkit/WebView; Ljava/lang/String;)V

    # increase loadOffset by 12
    sget v0, Lshadertoy/app/ShaderToyWebViewClient; -> loadOffset: I
    add-int/lit8 v0, v0, 12
    sput v0, Lshadertoy/app/ShaderToyWebViewClient; -> loadOffset: I

    return-void
.end method

.method public static fetch(Landroid/webkit/WebView; Ljava/lang/String;)V
    .locals 2

    const-string v0, "FETCH"
    invoke-static {v0, p1}, Landroid/util/Log; -> d(Ljava/lang/String; Ljava/lang/String;)I

    # build url "fetch('${url}').then(it => AndroidBridge.onFetchResult(it.text()))"
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder; -> <init>()V

    const-string v1, "fetch('"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

    const-string v1, "').then(it => it.text()).then(it => AndroidBridge.onFetchResult(it))"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder; -> append(Ljava/lang/String;) Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder; -> toString() Ljava/lang/String;
    move-result-object v0

    const/4 v1, 0
    invoke-virtual {p0, v0, v1}, Landroid/webkit/WebView; -> evaluateJavascript(Ljava/lang/String; Landroid/webkit/ValueCallback;)V

    return-void
.end method
