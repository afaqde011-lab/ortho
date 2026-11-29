package androidx.compose.ui.platform;

import androidx.compose.ui.unit.IntSize;
import kotlin.Metadata;

/* JADX INFO: compiled from: WindowInfo.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0005\bg\u0018\u00002\u00020\u0001R\u001a\u0010\u0002\u001a\u00020\u00038VX\u0096\u0004ø\u0001\u0000ø\u0001\u0001¢\u0006\u0006\u001a\u0004\b\u0004\u0010\u0005R\u0012\u0010\u0006\u001a\u00020\u0007X¦\u0004¢\u0006\u0006\u001a\u0004\b\u0006\u0010\bR \u0010\t\u001a\u00020\n8VX\u0096\u0004ø\u0001\u0000ø\u0001\u0001¢\u0006\f\u0012\u0004\b\u000b\u0010\f\u001a\u0004\b\r\u0010\u000eø\u0001\u0002\u0082\u0002\u0011\n\u0005\b¡\u001e0\u0001\n\u0002\b!\n\u0004\b!0\u0001¨\u0006\u000fÀ\u0006\u0001"}, d2 = {"Landroidx/compose/ui/platform/WindowInfo;", "", "containerSize", "Landroidx/compose/ui/unit/IntSize;", "getContainerSize-YbymL2g", "()J", "isWindowFocused", "", "()Z", "keyboardModifiers", "Landroidx/compose/ui/input/pointer/PointerKeyboardModifiers;", "getKeyboardModifiers-k7X9c1A$annotations", "()V", "getKeyboardModifiers-k7X9c1A", "()I", "ui_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public interface WindowInfo {

    /* JADX INFO: renamed from: androidx.compose.ui.platform.WindowInfo$-CC, reason: invalid class name */
    /* JADX INFO: compiled from: WindowInfo.kt */
    public final /* synthetic */ class CC {
        /* JADX INFO: renamed from: $default$getContainerSize-YbymL2g, reason: not valid java name */
        public static long m217$default$getContainerSizeYbymL2g(WindowInfo windowInfo) {
            long j = Integer.MIN_VALUE;
            return IntSize.m1251constructorimpl((j & 4294967295L) | (j << 32));
        }

        /* JADX INFO: renamed from: getKeyboardModifiers-k7X9c1A$annotations, reason: not valid java name */
        public static /* synthetic */ void m219getKeyboardModifiersk7X9c1A$annotations() {
        }
    }

    /* JADX INFO: renamed from: getContainerSize-YbymL2g */
    long mo157getContainerSizeYbymL2g();

    /* JADX INFO: renamed from: getKeyboardModifiers-k7X9c1A */
    int mo158getKeyboardModifiersk7X9c1A();

    boolean isWindowFocused();
}
