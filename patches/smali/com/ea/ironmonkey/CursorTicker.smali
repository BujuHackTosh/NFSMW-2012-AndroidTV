.class final Lcom/ea/ironmonkey/CursorTicker;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    invoke-static {}, Lcom/ea/ironmonkey/ControllerInputBridge;->tick()V

    return-void
.end method
