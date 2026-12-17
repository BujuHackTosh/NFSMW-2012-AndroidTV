.class public final Lcom/ea/ironmonkey/ControllerInputBridge;
.super Ljava/lang/Object;


# static fields
.field private static sConnected:Z

.field private static sController:Lcom/ea/ironmonkey/MogaController;

# --- Cursor mode ---
# true = write controller-debug.log again (per-event disk writes)
.field private static final DEBUG_LOG:Z = false

# Share/Select button toggles the cursor
.field private static final TOGGLE_KEY:I = 0x6d

# engine key sent for B while the cursor is on
.field private static final BACK_KEY:I = 0x4

.field private static sCursorOn:Z

.field private static sTouching:Z

.field private static sTickerRunning:Z

.field private static sCx:F

.field private static sCy:F

.field private static sStickX:F

.field private static sStickY:F

.field private static sHatX:I

.field private static sHatY:I

.field private static sDownTime:J

.field private static sDot:Landroid/view/View;

.field private static sView:Lcom/ea/ironmonkey/GameGLSurfaceView;


# direct methods
.method public static dispatch(Lcom/ea/ironmonkey/GameGLSurfaceView;Landroid/view/KeyEvent;I)Z
    .locals 4

    const-string v0, "NFSMW_CTRL"

    const-string v1, "dispatch entered"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->DEBUG_LOG:Z

    if-eqz v0, :cond_nolog_key

    invoke-virtual {p0}, Lcom/ea/ironmonkey/GameGLSurfaceView;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RAW_KEY source="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/InputEvent;->getSource()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " keycode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " action="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " device="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/InputEvent;->getDeviceId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/ea/ironmonkey/ControllerDebug;->log(Landroid/content/Context;Ljava/lang/String;)V

    :cond_nolog_key

    invoke-virtual {p1}, Landroid/view/InputEvent;->getSource()I

    move-result v0

    const-string v1, "NFSMW_CTRL"

    const-string v2, "INPUT SOURCE:"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v1, 0x401

    and-int v2, v0, v1

    if-ne v2, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v1, 0x201

    and-int v2, v0, v1

    if-ne v2, v1, :cond_1

    goto :goto_0

    :cond_1
    const v1, 0x1000010

    and-int v2, v0, v1

    if-ne v2, v1, :cond_8

    :goto_0
    const-string v0, "NFSMW_CTRL"

    const-string v1, "source filter passed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const-string v1, "NFSMW_CTRL"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x4

    if-eq v0, v1, :goto_1

    const/16 v1, 0x13

    if-lt v0, v1, :cond_2

    const/16 v1, 0x16

    if-gt v0, v1, :cond_2

    goto :goto_1

    :cond_2
    const/16 v1, 0x60

    if-lt v0, v1, :cond_3

    const/16 v1, 0x61

    if-gt v0, v1, :cond_3

    goto :goto_1

    :cond_3
    const/16 v1, 0x63

    if-lt v0, v1, :cond_4

    const/16 v1, 0x64

    if-gt v0, v1, :cond_4

    goto :goto_1

    :cond_4
    const/16 v1, 0x66

    if-lt v0, v1, :cond_8

    const/16 v1, 0x69

    if-gt v0, v1, :cond_5

    goto :goto_1

    :cond_5
    const/16 v1, 0x6c

    if-lt v0, v1, :cond_8

    const/16 v1, 0x6d

    if-gt v0, v1, :cond_8

    :goto_1
    invoke-static {p0, p1, p2, v0}, Lcom/ea/ironmonkey/ControllerInputBridge;->handleKey(Lcom/ea/ironmonkey/GameGLSurfaceView;Landroid/view/KeyEvent;II)Z

    move-result v1

    if-eqz v1, :cond_navpass

    const/4 v0, 0x1

    return v0

    :cond_navpass
    const-string v0, "NFSMW_CTRL"

    const-string v1, "key accepted; preparing GL queue"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sController:Lcom/ea/ironmonkey/MogaController;

    if-nez v1, :cond_6

    new-instance v1, Lcom/ea/ironmonkey/MogaController;

    invoke-direct {v1}, Lcom/ea/ironmonkey/MogaController;-><init>()V

    sput-object v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sController:Lcom/ea/ironmonkey/MogaController;

    :cond_6
    sget-boolean v2, Lcom/ea/ironmonkey/ControllerInputBridge;->sConnected:Z

    if-nez v2, :cond_7

    const/4 v2, 0x1

    sput-boolean v2, Lcom/ea/ironmonkey/ControllerInputBridge;->sConnected:Z

    goto :goto_2

    :cond_7
    const/4 v2, 0x0

    :goto_2
    new-instance v3, Lcom/ea/ironmonkey/ControllerInputBridge$KeyRunnable;

    invoke-direct {v3, v1, p1, p2, v2}, Lcom/ea/ironmonkey/ControllerInputBridge$KeyRunnable;-><init>(Lcom/ea/ironmonkey/MogaController;Landroid/view/KeyEvent;IZ)V

    invoke-virtual {p0, v3}, Lcom/ea/ironmonkey/GameGLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    return v0

    :cond_8
    const-string v0, "NFSMW_CTRL"

    const-string v1, "event rejected by bridge"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method

.method public static dispatchMotion(Lcom/ea/ironmonkey/GameGLSurfaceView;Landroid/view/MotionEvent;)Z
    .locals 12

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Landroid/view/InputEvent;->getSource()I

    move-result v0

    const v1, 0x1000010

    and-int v0, v0, v1

    if-ne v0, v1, :cond_4

    invoke-static {p0, p1}, Lcom/ea/ironmonkey/ControllerInputBridge;->handleMotion(Lcom/ea/ironmonkey/GameGLSurfaceView;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_notcursor

    const/4 v0, 0x1

    return v0

    :cond_notcursor
    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->DEBUG_LOG:Z

    if-eqz v0, :cond_nolog_motion

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/ea/ironmonkey/ControllerDebug;->logMotion(Landroid/content/Context;Landroid/view/MotionEvent;)V

    :cond_nolog_motion

    sget-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sController:Lcom/ea/ironmonkey/MogaController;

    if-nez v0, :cond_2

    new-instance v0, Lcom/ea/ironmonkey/MogaController;

    invoke-direct {v0}, Lcom/ea/ironmonkey/MogaController;-><init>()V

    sput-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sController:Lcom/ea/ironmonkey/MogaController;

    :cond_2
    invoke-virtual {p1}, Landroid/view/InputEvent;->getEventTime()J

    move-result-wide v3

    invoke-virtual {p1}, Landroid/view/InputEvent;->getDeviceId()I

    move-result v5

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sConnected:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sConnected:Z

    new-instance v1, Lcom/bda/controller/StateEvent;

    move-wide v2, v3

    move v4, v5

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-direct/range {v1 .. v6}, Lcom/bda/controller/StateEvent;-><init>(JIII)V

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/InputEvent;->getEventTime()J

    move-result-wide v3

    invoke-virtual {p1}, Landroid/view/InputEvent;->getDeviceId()I

    move-result v5

    new-instance v2, Lcom/bda/controller/MotionEvent;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v6

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v7

    const v0, 0x3f733333    # 0.95f

    invoke-static {v6, v0}, Ljava/lang/Math;->min(FF)F

    move-result v6

    invoke-static {v7, v0}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const v0, -0x408ccccd    # -0.95f

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-static {v7, v0}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-static {v6}, Lcom/ea/ironmonkey/ControllerInputBridge;->deadzone(F)F

    move-result v6

    invoke-static {v7}, Lcom/ea/ironmonkey/ControllerInputBridge;->deadzone(F)F

    move-result v7

    const/16 v0, 0xb

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v8

    const v0, 0x3f733333    # 0.95f

    invoke-static {v8, v0}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const v0, -0x408ccccd    # -0.95f

    invoke-static {v8, v0}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const/16 v0, 0xe

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v9

    const v0, 0x3f733333    # 0.95f

    invoke-static {v9, v0}, Ljava/lang/Math;->min(FF)F

    move-result v9

    const v0, -0x408ccccd    # -0.95f

    invoke-static {v9, v0}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct/range {v2 .. v11}, Lcom/bda/controller/MotionEvent;-><init>(JIFFFFFF)V

    new-instance v6, Lcom/ea/ironmonkey/ControllerMotionRunnable;

    sget-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sController:Lcom/ea/ironmonkey/MogaController;

    invoke-direct {v6, v0, v1, v2}, Lcom/ea/ironmonkey/ControllerMotionRunnable;-><init>(Lcom/ea/ironmonkey/MogaController;Lcom/bda/controller/StateEvent;Lcom/bda/controller/MotionEvent;)V

    invoke-virtual {p0, v6}, Lcom/ea/ironmonkey/GameGLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    return v0

    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public static resetConnection()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sConnected:Z

    invoke-static {}, Lcom/ea/ironmonkey/ControllerInputBridge;->cursorReset()V

    return-void
.end method

.method private static activityOf(Lcom/ea/ironmonkey/GameGLSurfaceView;)Lcom/ea/ironmonkey/GameActivityMain;
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v1, v0, Lcom/ea/ironmonkey/GameActivityMain;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/ea/ironmonkey/GameActivityMain;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private static sendNav(Lcom/ea/ironmonkey/GameGLSurfaceView;IZ)V
    .locals 3

    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->activityOf(Lcom/ea/ironmonkey/GameGLSurfaceView;)Lcom/ea/ironmonkey/GameActivityMain;

    move-result-object v0

    if-eqz v0, :cond_end

    const/4 v1, 0x0

    if-eqz p2, :cond_up

    new-instance v2, Lcom/ea/ironmonkey/GameActivityMain$3;

    invoke-direct {v2, v0, p1, v1}, Lcom/ea/ironmonkey/GameActivityMain$3;-><init>(Lcom/ea/ironmonkey/GameActivityMain;II)V

    invoke-virtual {p0, v2}, Lcom/ea/ironmonkey/GameGLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_up
    new-instance v2, Lcom/ea/ironmonkey/GameActivityMain$4;

    invoke-direct {v2, v0, p1, v1}, Lcom/ea/ironmonkey/GameActivityMain$4;-><init>(Lcom/ea/ironmonkey/GameActivityMain;II)V

    invoke-virtual {p0, v2}, Lcom/ea/ironmonkey/GameGLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    :cond_end
    return-void
.end method

.method private static clampCursor(Lcom/ea/ironmonkey/GameGLSurfaceView;)V
    .locals 4

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v3

    sget v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sput v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v3

    sget v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sCy:F

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sput v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sCy:F

    return-void
.end method

.method private static updateDot()V
    .locals 4

    sget-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sDot:Landroid/view/View;

    if-eqz v0, :cond_end

    const v3, 0x41b00000    # 22.0f (dot radius)

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v2, :cond_margin

    sget v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    sub-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/view/View;->setX(F)V

    sget v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sCy:F

    sub-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/view/View;->setY(F)V

    return-void

    :cond_margin
    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    sget v2, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    sget v2, Lcom/ea/ironmonkey/ControllerInputBridge;->sCy:F

    sub-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_end
    return-void
.end method

.method private static ensureDot(Lcom/ea/ironmonkey/GameGLSurfaceView;)V
    .locals 5

    sget-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sDot:Landroid/view/View;

    if-eqz v0, :cond_create

    return-void

    :cond_create
    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->activityOf(Lcom/ea/ironmonkey/GameGLSurfaceView;)Lcom/ea/ironmonkey/GameActivityMain;

    move-result-object v0

    if-eqz v0, :cond_end

    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v3, -0x33009600

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v3, 0x4

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x2c

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    sput-object v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sDot:Landroid/view/View;

    :cond_end
    return-void
.end method

.method private static sendTouch(Lcom/ea/ironmonkey/GameGLSurfaceView;I)V
    .locals 9

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    if-nez p1, :cond_notdown

    sput-wide v2, Lcom/ea/ironmonkey/ControllerInputBridge;->sDownTime:J

    :cond_notdown
    sget-wide v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sDownTime:J

    move v4, p1

    sget v5, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    sget v6, Lcom/ea/ironmonkey/ControllerInputBridge;->sCy:F

    const/4 v7, 0x0

    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v8

    const/16 v0, 0x1002

    invoke-virtual {v8, v0}, Landroid/view/MotionEvent;->setSource(I)V

    invoke-virtual {p0, v8}, Lcom/ea/ironmonkey/GameGLSurfaceView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v8}, Landroid/view/MotionEvent;->recycle()V

    return-void
.end method

.method private static touchDown(Lcom/ea/ironmonkey/GameGLSurfaceView;)V
    .locals 2

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTouching:Z

    if-nez v0, :cond_end

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTouching:Z

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/ea/ironmonkey/ControllerInputBridge;->sendTouch(Lcom/ea/ironmonkey/GameGLSurfaceView;I)V

    :cond_end
    return-void
.end method

.method private static touchUp(Lcom/ea/ironmonkey/GameGLSurfaceView;)V
    .locals 2

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTouching:Z

    if-eqz v0, :cond_end

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTouching:Z

    const/4 v1, 0x1

    invoke-static {p0, v1}, Lcom/ea/ironmonkey/ControllerInputBridge;->sendTouch(Lcom/ea/ironmonkey/GameGLSurfaceView;I)V

    :cond_end
    return-void
.end method

.method private static moveCursor(Lcom/ea/ironmonkey/GameGLSurfaceView;FF)V
    .locals 2

    sget v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    add-float/2addr v0, p1

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    sget v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCy:F

    add-float/2addr v0, p2

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCy:F

    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->clampCursor(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    invoke-static {}, Lcom/ea/ironmonkey/ControllerInputBridge;->updateDot()V

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTouching:Z

    if-eqz v0, :cond_end

    const/4 v1, 0x2

    invoke-static {p0, v1}, Lcom/ea/ironmonkey/ControllerInputBridge;->sendTouch(Lcom/ea/ironmonkey/GameGLSurfaceView;I)V

    :cond_end
    return-void
.end method

.method private static axisSpeed(F)F
    .locals 4

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3e19999a    # 0.15f deadzone

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_move

    const/4 v0, 0x0

    return v0

    :cond_move
    sub-float/2addr v0, v1

    const v1, 0x3f59999a    # 0.85f

    div-float/2addr v0, v1

    mul-float/2addr v0, v0

    const/high16 v1, 0x41900000    # max pixels per tick

    mul-float/2addr v0, v1

    const/4 v1, 0x0

    cmpg-float v2, p0, v1

    if-gez v2, :cond_pos

    neg-float v0, v0

    :cond_pos
    return v0
.end method

.method public static tick()V
    .locals 5

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTickerRunning:Z

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCursorOn:Z

    if-eqz v0, :cond_end

    sget-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sView:Lcom/ea/ironmonkey/GameGLSurfaceView;

    if-eqz v0, :cond_end

    sget v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sStickX:F

    invoke-static {v1}, Lcom/ea/ironmonkey/ControllerInputBridge;->axisSpeed(F)F

    move-result v1

    sget v2, Lcom/ea/ironmonkey/ControllerInputBridge;->sStickY:F

    invoke-static {v2}, Lcom/ea/ironmonkey/ControllerInputBridge;->axisSpeed(F)F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v4, v1, v3

    if-nez v4, :cond_go

    cmpl-float v4, v2, v3

    if-eqz v4, :cond_end

    :cond_go
    invoke-static {v0, v1, v2}, Lcom/ea/ironmonkey/ControllerInputBridge;->moveCursor(Lcom/ea/ironmonkey/GameGLSurfaceView;FF)V

    new-instance v3, Lcom/ea/ironmonkey/CursorTicker;

    invoke-direct {v3}, Lcom/ea/ironmonkey/CursorTicker;-><init>()V

    const-wide/16 v1, 0x10

    invoke-virtual {v0, v3, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v1, 0x1

    sput-boolean v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sTickerRunning:Z

    :cond_end
    return-void
.end method

.method private static ensureTicker(Lcom/ea/ironmonkey/GameGLSurfaceView;)V
    .locals 2

    sput-object p0, Lcom/ea/ironmonkey/ControllerInputBridge;->sView:Lcom/ea/ironmonkey/GameGLSurfaceView;

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTickerRunning:Z

    if-nez v0, :cond_end

    const/4 v0, 0x1

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTickerRunning:Z

    new-instance v1, Lcom/ea/ironmonkey/CursorTicker;

    invoke-direct {v1}, Lcom/ea/ironmonkey/CursorTicker;-><init>()V

    invoke-virtual {p0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_end
    return-void
.end method

.method private static cursorOn(Lcom/ea/ironmonkey/GameGLSurfaceView;)V
    .locals 3

    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->ensureDot(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    sget v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-nez v2, :cond_placed

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    int-to-float v0, v0

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCx:F

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    int-to-float v0, v0

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCy:F

    :cond_placed
    const/4 v0, 0x1

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCursorOn:Z

    sput-object p0, Lcom/ea/ironmonkey/ControllerInputBridge;->sView:Lcom/ea/ironmonkey/GameGLSurfaceView;

    invoke-static {}, Lcom/ea/ironmonkey/ControllerInputBridge;->updateDot()V

    sget-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sDot:Landroid/view/View;

    if-eqz v0, :cond_end

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    :cond_end
    const-string v0, "NFSMW_CTRL"

    const-string v1, "cursor on"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static cursorOff(Lcom/ea/ironmonkey/GameGLSurfaceView;)V
    .locals 3

    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->touchUp(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCursorOn:Z

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sStickX:F

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sStickY:F

    sget-object v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sDot:Landroid/view/View;

    if-eqz v1, :cond_end

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_end
    const-string v0, "NFSMW_CTRL"

    const-string v1, "cursor off"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static cursorReset()V
    .locals 3

    const/4 v0, 0x0

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCursorOn:Z

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTouching:Z

    sput-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sTickerRunning:Z

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sStickX:F

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sStickY:F

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sHatX:I

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sHatY:I

    sget-object v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sDot:Landroid/view/View;

    if-eqz v1, :cond_nodot

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_nodot
    const/4 v0, 0x0

    sput-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sDot:Landroid/view/View;

    sput-object v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sView:Lcom/ea/ironmonkey/GameGLSurfaceView;

    return-void
.end method

.method private static nudgeKey(Lcom/ea/ironmonkey/GameGLSurfaceView;I)V
    .locals 5

    const/high16 v0, 0x41f00000    # 30.0f step

    neg-float v4, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v3, 0x13

    if-ne p1, v3, :cond_not_up

    move v2, v4

    goto :cond_apply

    :cond_not_up
    const/16 v3, 0x14

    if-ne p1, v3, :cond_not_down

    move v2, v0

    goto :cond_apply

    :cond_not_down
    const/16 v3, 0x15

    if-ne p1, v3, :cond_not_left

    move v1, v4

    goto :cond_apply

    :cond_not_left
    move v1, v0

    :cond_apply
    invoke-static {p0, v1, v2}, Lcom/ea/ironmonkey/ControllerInputBridge;->moveCursor(Lcom/ea/ironmonkey/GameGLSurfaceView;FF)V

    return-void
.end method

.method private static hatSign(F)I
    .locals 2

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_notpos

    const/4 v0, 0x1

    return v0

    :cond_notpos
    const v0, -0x41000000    # -0.5f

    cmpg-float v1, p0, v0

    if-gez v1, :cond_zero

    const/4 v0, -0x1

    return v0

    :cond_zero
    const/4 v0, 0x0

    return v0
.end method

.method private static handleHat(Lcom/ea/ironmonkey/GameGLSurfaceView;Landroid/view/MotionEvent;)V
    .locals 4

    const/16 v0, 0xf

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    invoke-static {v0}, Lcom/ea/ironmonkey/ControllerInputBridge;->hatSign(F)I

    move-result v1

    const/16 v0, 0x10

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    invoke-static {v0}, Lcom/ea/ironmonkey/ControllerInputBridge;->hatSign(F)I

    move-result v2

    sget v3, Lcom/ea/ironmonkey/ControllerInputBridge;->sHatX:I

    if-eq v1, v3, :cond_xsame

    if-eqz v1, :cond_xsame

    if-gez v1, :cond_right

    const/16 v0, 0x15

    goto :cond_xnudge

    :cond_right
    const/16 v0, 0x16

    :cond_xnudge
    invoke-static {p0, v0}, Lcom/ea/ironmonkey/ControllerInputBridge;->nudgeKey(Lcom/ea/ironmonkey/GameGLSurfaceView;I)V

    :cond_xsame
    sput v1, Lcom/ea/ironmonkey/ControllerInputBridge;->sHatX:I

    sget v3, Lcom/ea/ironmonkey/ControllerInputBridge;->sHatY:I

    if-eq v2, v3, :cond_ysame

    if-eqz v2, :cond_ysame

    if-gez v2, :cond_down

    const/16 v0, 0x13

    goto :cond_ynudge

    :cond_down
    const/16 v0, 0x14

    :cond_ynudge
    invoke-static {p0, v0}, Lcom/ea/ironmonkey/ControllerInputBridge;->nudgeKey(Lcom/ea/ironmonkey/GameGLSurfaceView;I)V

    :cond_ysame
    sput v2, Lcom/ea/ironmonkey/ControllerInputBridge;->sHatY:I

    return-void
.end method

.method private static handleMotion(Lcom/ea/ironmonkey/GameGLSurfaceView;Landroid/view/MotionEvent;)Z
    .locals 2

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCursorOn:Z

    if-nez v0, :cond_active

    const/4 v0, 0x0

    return v0

    :cond_active
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sStickX:F

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    sput v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sStickY:F

    invoke-static {p0, p1}, Lcom/ea/ironmonkey/ControllerInputBridge;->handleHat(Lcom/ea/ironmonkey/GameGLSurfaceView;Landroid/view/MotionEvent;)V

    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->ensureTicker(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    const/4 v0, 0x1

    return v0
.end method

.method private static handleKey(Lcom/ea/ironmonkey/GameGLSurfaceView;Landroid/view/KeyEvent;II)Z
    .locals 2

    const/4 v0, 0x4

    if-eq p3, v0, :cond_toggle

    const/16 v0, 0x6d

    if-ne p3, v0, :cond_notoggle

    :cond_toggle
    if-nez p2, :cond_consume

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-gtz v0, :cond_consume

    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCursorOn:Z

    if-eqz v0, :cond_turnon

    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->cursorOff(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    goto :cond_consume

    :cond_turnon
    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->cursorOn(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    goto :cond_consume

    :cond_notoggle
    sget-boolean v0, Lcom/ea/ironmonkey/ControllerInputBridge;->sCursorOn:Z

    if-nez v0, :cond_active

    const/4 v0, 0x0

    return v0

    :cond_active
    const/16 v0, 0x68

    if-eq p3, v0, :cond_exit

    const/16 v0, 0x69

    if-eq p3, v0, :cond_exit

    const/16 v0, 0x60

    if-eq p3, v0, :cond_a

    const/16 v0, 0x61

    if-eq p3, v0, :cond_b

    const/16 v0, 0x13

    if-lt p3, v0, :cond_pass

    const/16 v0, 0x16

    if-gt p3, v0, :cond_pass

    if-nez p2, :cond_consume

    invoke-static {p0, p3}, Lcom/ea/ironmonkey/ControllerInputBridge;->nudgeKey(Lcom/ea/ironmonkey/GameGLSurfaceView;I)V

    goto :cond_consume

    :cond_a
    if-nez p2, :cond_a_up

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-gtz v0, :cond_consume

    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->touchDown(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    goto :cond_consume

    :cond_a_up
    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->touchUp(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    goto :cond_consume

    :cond_b
    if-nez p2, :cond_b_up

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-gtz v0, :cond_consume

    const/4 v0, 0x1

    goto :cond_b_send

    :cond_b_up
    const/4 v0, 0x0

    :cond_b_send
    sget v1, Lcom/ea/ironmonkey/ControllerInputBridge;->BACK_KEY:I

    invoke-static {p0, v1, v0}, Lcom/ea/ironmonkey/ControllerInputBridge;->sendNav(Lcom/ea/ironmonkey/GameGLSurfaceView;IZ)V

    goto :cond_consume

    :cond_exit
    invoke-static {p0}, Lcom/ea/ironmonkey/ControllerInputBridge;->cursorOff(Lcom/ea/ironmonkey/GameGLSurfaceView;)V

    :cond_pass
    const/4 v0, 0x0

    return v0

    :cond_consume
    const/4 v0, 0x1

    return v0
.end method

.method private static deadzone(F)F
    .locals 3

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3df5c28f    # 0.12f stick deadzone

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_out

    const/4 v0, 0x0

    return v0

    :cond_out
    sub-float/2addr v0, v1

    const v1, 0x3f6147ae    # 0.88f = 1 - 0.12

    div-float/2addr v0, v1

    const/4 v1, 0x0

    cmpg-float v2, p0, v1

    if-gez v2, :cond_pos

    neg-float v0, v0

    :cond_pos
    return v0
.end method
