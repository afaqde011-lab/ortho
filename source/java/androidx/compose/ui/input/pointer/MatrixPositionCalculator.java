package androidx.compose.ui.input.pointer;

import androidx.appcompat.R;
import kotlin.Metadata;

/* JADX INFO: compiled from: PointerInputEventProcessor.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b`\u0018\u00002\u00020\u0001J\u001a\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&ø\u0001\u0000¢\u0006\u0004\b\u0006\u0010\u0007ø\u0001\u0001\u0082\u0002\r\n\u0005\b¡\u001e0\u0001\n\u0004\b!0\u0001¨\u0006\bÀ\u0006\u0001"}, d2 = {"Landroidx/compose/ui/input/pointer/MatrixPositionCalculator;", "Landroidx/compose/ui/input/pointer/PositionCalculator;", "localToScreen", "", "localTransform", "Landroidx/compose/ui/graphics/Matrix;", "localToScreen-58bKbWc", "([F)V", "ui_release"}, k = 1, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
public interface MatrixPositionCalculator extends PositionCalculator {
    /* JADX INFO: renamed from: localToScreen-58bKbWc, reason: not valid java name */
    void m5937localToScreen58bKbWc(float[] localTransform);
}
