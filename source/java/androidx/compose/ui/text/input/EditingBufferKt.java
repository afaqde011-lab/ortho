package androidx.compose.ui.text.input;

import androidx.compose.ui.text.TextRange;
import androidx.compose.ui.text.TextRangeKt;
import androidx.constraintlayout.core.motion.utils.TypedValues;
import kotlin.Metadata;

/* JADX INFO: compiled from: EditingBuffer.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001a\"\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u0001H\u0000ø\u0001\u0000¢\u0006\u0004\b\u0004\u0010\u0005\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006\u0006"}, d2 = {"updateRangeAfterDelete", "Landroidx/compose/ui/text/TextRange;", TypedValues.AttributesType.S_TARGET, "deleted", "updateRangeAfterDelete-pWDy79M", "(JJ)J", "ui-text_release"}, k = 2, mv = {1, 9, 0}, xi = 48)
public final class EditingBufferKt {
    /* JADX INFO: renamed from: updateRangeAfterDelete-pWDy79M, reason: not valid java name */
    public static final long m675updateRangeAfterDeletepWDy79M(long j, long j2) {
        int iM505getLengthimpl;
        int iM507getMinimpl = TextRange.m507getMinimpl(j);
        int iM506getMaximpl = TextRange.m506getMaximpl(j);
        if (TextRange.m511intersects5zctL8(j2, j)) {
            if (TextRange.m499contains5zctL8(j2, j)) {
                iM507getMinimpl = TextRange.m507getMinimpl(j2);
                iM506getMaximpl = iM507getMinimpl;
            } else {
                if (TextRange.m499contains5zctL8(j, j2)) {
                    iM505getLengthimpl = TextRange.m505getLengthimpl(j2);
                } else if (TextRange.m500containsimpl(j2, iM507getMinimpl)) {
                    iM507getMinimpl = TextRange.m507getMinimpl(j2);
                    iM505getLengthimpl = TextRange.m505getLengthimpl(j2);
                } else {
                    iM506getMaximpl = TextRange.m507getMinimpl(j2);
                }
                iM506getMaximpl -= iM505getLengthimpl;
            }
        } else if (iM506getMaximpl > TextRange.m507getMinimpl(j2)) {
            iM507getMinimpl -= TextRange.m505getLengthimpl(j2);
            iM505getLengthimpl = TextRange.m505getLengthimpl(j2);
            iM506getMaximpl -= iM505getLengthimpl;
        }
        return TextRangeKt.TextRange(iM507getMinimpl, iM506getMaximpl);
    }
}
