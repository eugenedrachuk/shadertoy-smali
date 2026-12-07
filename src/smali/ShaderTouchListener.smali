.class public Lshadertoy/app/ShaderTouchListener;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;

#       normalized       #
.field private currentX: F
.field private currentY: F

.field private lastClickX: F
.field private lastClickY: F
##########################

.field private prevEventX: F
.field private prevEventY: F

.method public constructor <init>() V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object; -> <init>() V

    const/high16 v0, 0x3f000000 # 0.5f
    iput v0, p0, Lshadertoy/app/ShaderTouchListener; -> currentX: F
    iput v0, p0, Lshadertoy/app/ShaderTouchListener; -> currentY: F
    iput v0, p0, Lshadertoy/app/ShaderTouchListener; -> lastClickX: F
    iput v0, p0, Lshadertoy/app/ShaderTouchListener; -> lastClickY: F

    return-void
.end method

# overrides
.method public onTouch(Landroid/view/View; Landroid/view/MotionEvent;) Z
    .locals 7

    # early exit if this is not the first pointer
    invoke-virtual {p2}, Landroid/view/MotionEvent; -> getActionIndex() I
    move-result v0
    if-nez v0, :exit

    invoke-direct {p0, p1, p2}, Lshadertoy/app/ShaderTouchListener; -> calculateMotion(
        Landroid/view/View;
        Landroid/view/MotionEvent;
    ) V

    iget v1, p0, Lshadertoy/app/ShaderTouchListener; -> currentX: F
    iget v2, p0, Lshadertoy/app/ShaderTouchListener; -> currentY: F

    # ACTION_DOWN = 0, ACTION_UP = 1, ACTION_MOVE = 2, ACTION_CANCEL = 3
    invoke-virtual {p2}, Landroid/view/MotionEvent; -> getActionMasked() I
    move-result v0
    packed-switch v0, :switch_action
    goto :exit # not interested in this action
    :switch_action
    .packed-switch 0
        :action_down
        :action_up
        :action_move
        :action_cancel
    .end packed-switch

    :action_down
        iput v1, p0, Lshadertoy/app/ShaderTouchListener; -> lastClickX: F
        iput v2, p0, Lshadertoy/app/ShaderTouchListener; -> lastClickY: F
        move    v3, v1
        move    v4, v2
        const/4 v5, 1
        const/4 v6, 1
        goto :update_mouse
    :action_up
    :action_cancel
        iget    v3, p0, Lshadertoy/app/ShaderTouchListener; -> lastClickX: F
        iget    v4, p0, Lshadertoy/app/ShaderTouchListener; -> lastClickY: F
        const/4 v5, 0
        const/4 v6, 0
        goto :update_mouse
    :action_move
        iget    v3, p0, Lshadertoy/app/ShaderTouchListener; -> lastClickX: F
        iget    v4, p0, Lshadertoy/app/ShaderTouchListener; -> lastClickY: F
        const/4 v5, 1
        const/4 v6, 0

    :update_mouse
    invoke-static/range { v1 .. v6 }, Lshadertoy/app/ShaderToyLib; -> updateMouse(
        F # current_x
        F # current_y
        F # last_click_x
        F # last_click_y
        Z # is_pressed
        Z # is_clicked
    ) V

    :exit
    const/4 v0, 1
    return v0

.end method

.method private calculateMotion(Landroid/view/View; Landroid/view/MotionEvent;) V
    .locals 2

    invoke-virtual {p2}, Landroid/view/MotionEvent; -> getActionMasked() I
    move-result v0
    if-eqz v0, :remember_event_and_exit # ACTION_DOWN = 0
    const/4 v1, 2 # ACTION_MOVE = 2
    if-ne v0, v1, :exit

    # calculate dx
    invoke-virtual {p2}, Landroid/view/MotionEvent; -> getX() F
    move-result v0
    iget v1, p0, Lshadertoy/app/ShaderTouchListener; -> prevEventX: F
    iput v0, p0, Lshadertoy/app/ShaderTouchListener; -> prevEventX: F
    sub-float v0, v1, v0

    # normalize dx
    invoke-virtual {p1}, Landroid/view/View; -> getWidth() I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1

    # calculate new currentX
    iget v1, p0, Lshadertoy/app/ShaderTouchListener; -> currentX: F
    add-float/2addr v1, v0
    iput v1, p0, Lshadertoy/app/ShaderTouchListener; -> currentX: F

    # calculate dy
    invoke-virtual {p2}, Landroid/view/MotionEvent; -> getY() F
    move-result v0
    iget v1, p0, Lshadertoy/app/ShaderTouchListener; -> prevEventY: F
    iput v0, p0, Lshadertoy/app/ShaderTouchListener; -> prevEventY: F
    sub-float/2addr v0, v1

    # normalize dy
    invoke-virtual {p1}, Landroid/view/View; -> getHeight() I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v0, v1

    # calculate new currentY
    iget v1, p0, Lshadertoy/app/ShaderTouchListener; -> currentY: F
    add-float/2addr v1, v0
    iput v1, p0, Lshadertoy/app/ShaderTouchListener; -> currentY: F

    :exit
    return-void

    :remember_event_and_exit

    invoke-virtual {p2}, Landroid/view/MotionEvent; -> getX() F
    move-result v0
    iput v0, p0, Lshadertoy/app/ShaderTouchListener; -> prevEventX: F

    invoke-virtual {p2}, Landroid/view/MotionEvent; -> getY() F
    move-result v0
    iput v0, p0, Lshadertoy/app/ShaderTouchListener; -> prevEventY: F

    goto :exit

.end method
