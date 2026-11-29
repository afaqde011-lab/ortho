package androidx.compose.foundation.draganddrop;

import androidx.appcompat.R;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.input.pointer.PointerInputScope;
import kotlin.Metadata;

/* JADX INFO: compiled from: DragAndDropSource.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b`\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005H&ø\u0001\u0000¢\u0006\u0004\b\u0006\u0010\u0007ø\u0001\u0001\u0082\u0002\r\n\u0005\b¡\u001e0\u0001\n\u0004\b!0\u0001¨\u0006\bÀ\u0006\u0001"}, d2 = {"Landroidx/compose/foundation/draganddrop/DragAndDropStartDetectorScope;", "Landroidx/compose/ui/input/pointer/PointerInputScope;", "requestDragAndDropTransfer", "", "offset", "Landroidx/compose/ui/geometry/Offset;", "requestDragAndDropTransfer-k-4lQ0M", "(J)V", "foundation_release"}, k = 1, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
public interface DragAndDropStartDetectorScope extends PointerInputScope {

    /* JADX INFO: renamed from: androidx.compose.foundation.draganddrop.DragAndDropStartDetectorScope$-CC, reason: invalid class name */
    /* JADX INFO: compiled from: DragAndDropSource.kt */
    public final /* synthetic */ class CC {
        /* JADX INFO: renamed from: requestDragAndDropTransfer-k-4lQ0M$default, reason: not valid java name */
        public static /* synthetic */ void m501requestDragAndDropTransferk4lQ0M$default(DragAndDropStartDetectorScope dragAndDropStartDetectorScope, long j, int i, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: requestDragAndDropTransfer-k-4lQ0M");
            }
            if ((i & 1) != 0) {
                j = Offset.INSTANCE.m4463getUnspecifiedF1C5BW0();
            }
            dragAndDropStartDetectorScope.mo488requestDragAndDropTransferk4lQ0M(j);
        }
    }

    /* JADX INFO: renamed from: requestDragAndDropTransfer-k-4lQ0M */
    void mo488requestDragAndDropTransferk4lQ0M(long offset);
}
