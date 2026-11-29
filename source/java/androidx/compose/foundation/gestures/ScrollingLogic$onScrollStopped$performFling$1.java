package androidx.compose.foundation.gestures;

import androidx.appcompat.R;
import androidx.compose.ui.unit.Velocity;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;

/* JADX INFO: compiled from: Scrollable.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000\b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u008a@"}, d2 = {"<anonymous>", "Landroidx/compose/ui/unit/Velocity;", "velocity"}, k = 3, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
@DebugMetadata(c = "androidx.compose.foundation.gestures.ScrollingLogic$onScrollStopped$performFling$1", f = "Scrollable.kt", i = {0, 1, 1, 2, 2}, l = {748, 751, 754}, m = "invokeSuspend", n = {"velocity", "velocity", "available", "velocity", "velocityLeft"}, s = {"J$0", "J$0", "J$1", "J$0", "J$1"})
final class ScrollingLogic$onScrollStopped$performFling$1 extends SuspendLambda implements Function2<Velocity, Continuation<? super Velocity>, Object> {
    /* synthetic */ long J$0;
    long J$1;
    int label;
    final /* synthetic */ ScrollingLogic this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    ScrollingLogic$onScrollStopped$performFling$1(ScrollingLogic scrollingLogic, Continuation<? super ScrollingLogic$onScrollStopped$performFling$1> continuation) {
        super(2, continuation);
        this.this$0 = scrollingLogic;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> scrollingLogic$onScrollStopped$performFling$1 = new ScrollingLogic$onScrollStopped$performFling$1(this.this$0, continuation);
        scrollingLogic$onScrollStopped$performFling$1.J$0 = ((Velocity) obj).unbox-impl();
        return scrollingLogic$onScrollStopped$performFling$1;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
        return m702invokesFctU(((Velocity) obj).unbox-impl(), (Continuation) obj2);
    }

    /* JADX INFO: renamed from: invoke-sF-c-tU, reason: not valid java name */
    public final Object m702invokesFctU(long j, Continuation<? super Velocity> continuation) {
        return create(Velocity.box-impl(j), continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0092  */
    public final Object invokeSuspend(Object obj) {
        Object objM5880dispatchPreFlingQWom1Mo;
        long j;
        long j2;
        Object objM694doFlingAnimationQWom1Mo;
        long j3;
        Object objM5878dispatchPostFlingRZ2iAVY;
        long j4;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            long j5 = this.J$0;
            this.J$0 = j5;
            this.label = 1;
            objM5880dispatchPreFlingQWom1Mo = this.this$0.nestedScrollDispatcher.m5880dispatchPreFlingQWom1Mo(j5, (Continuation) this);
            if (objM5880dispatchPreFlingQWom1Mo != coroutine_suspended) {
                j = j5;
            }
            return coroutine_suspended;
        }
        if (i == 1) {
            j = this.J$0;
            ResultKt.throwOnFailure(obj);
            objM5880dispatchPreFlingQWom1Mo = obj;
        } else {
            if (i == 2) {
                long j6 = this.J$1;
                long j7 = this.J$0;
                ResultKt.throwOnFailure(obj);
                j2 = j6;
                j = j7;
                objM694doFlingAnimationQWom1Mo = obj;
                j3 = ((Velocity) objM694doFlingAnimationQWom1Mo).unbox-impl();
                this.J$0 = j;
                this.J$1 = j3;
                this.label = 3;
                objM5878dispatchPostFlingRZ2iAVY = this.this$0.nestedScrollDispatcher.m5878dispatchPostFlingRZ2iAVY(Velocity.minus-AH228Gc(j2, j3), j3, (Continuation) this);
                if (objM5878dispatchPostFlingRZ2iAVY != coroutine_suspended) {
                    j4 = j;
                }
                return coroutine_suspended;
            }
            if (i != 3) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            long j8 = this.J$1;
            j4 = this.J$0;
            ResultKt.throwOnFailure(obj);
            j3 = j8;
            objM5878dispatchPostFlingRZ2iAVY = obj;
        }
        return Velocity.box-impl(Velocity.minus-AH228Gc(j4, Velocity.minus-AH228Gc(j3, ((Velocity) objM5878dispatchPostFlingRZ2iAVY).unbox-impl())));
        j2 = Velocity.minus-AH228Gc(j, ((Velocity) objM5880dispatchPreFlingQWom1Mo).unbox-impl());
        this.J$0 = j;
        this.J$1 = j2;
        this.label = 2;
        objM694doFlingAnimationQWom1Mo = this.this$0.m694doFlingAnimationQWom1Mo(j2, (Continuation) this);
        if (objM694doFlingAnimationQWom1Mo != coroutine_suspended) {
            j3 = ((Velocity) objM694doFlingAnimationQWom1Mo).unbox-impl();
            this.J$0 = j;
            this.J$1 = j3;
            this.label = 3;
            objM5878dispatchPostFlingRZ2iAVY = this.this$0.nestedScrollDispatcher.m5878dispatchPostFlingRZ2iAVY(Velocity.minus-AH228Gc(j2, j3), j3, (Continuation) this);
            if (objM5878dispatchPostFlingRZ2iAVY != coroutine_suspended) {
                j4 = j;
                return Velocity.box-impl(Velocity.minus-AH228Gc(j4, Velocity.minus-AH228Gc(j3, ((Velocity) objM5878dispatchPostFlingRZ2iAVY).unbox-impl())));
            }
        }
        return coroutine_suspended;
    }
}
