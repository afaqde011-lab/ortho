package androidx.compose.foundation.text.input.internal.selection;

import androidx.appcompat.R;
import androidx.compose.foundation.text.input.internal.IndexTransformationType;
import androidx.compose.foundation.text.input.internal.TransformedTextFieldState;
import androidx.compose.foundation.text.input.internal.WedgeAffinity;
import androidx.compose.ui.text.TextRange;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;

/* JADX INFO: compiled from: TextPreparedSelection.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a%\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00032\u0006\u0010\u0005\u001a\u00020\u0006H\u0001¢\u0006\u0002\u0010\u0007¨\u0006\b"}, d2 = {"calculateNextCursorPositionAndWedgeAffinity", "Landroidx/compose/foundation/text/input/internal/selection/CursorAndWedgeAffinity;", "proposedCursor", "", "cursor", "transformedTextFieldState", "Landroidx/compose/foundation/text/input/internal/TransformedTextFieldState;", "(IILandroidx/compose/foundation/text/input/internal/TransformedTextFieldState;)J", "foundation_release"}, k = 2, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
public final class TextPreparedSelectionKt {

    /* JADX INFO: compiled from: TextPreparedSelection.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[IndexTransformationType.values().length];
            try {
                iArr[IndexTransformationType.Untransformed.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[IndexTransformationType.Deletion.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[IndexTransformationType.Replacement.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[IndexTransformationType.Insertion.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    public static final long calculateNextCursorPositionAndWedgeAffinity(int i, int i2, TransformedTextFieldState transformedTextFieldState) throws NoWhenBranchMatchedException {
        IndexTransformationType indexTransformationType;
        if (i == -1) {
            return CursorAndWedgeAffinity.m1682constructorimpl(i2);
        }
        boolean z = i > i2;
        long jM1665mapFromTransformedjx7JFs = transformedTextFieldState.m1665mapFromTransformedjx7JFs(i);
        long jM1668mapToTransformedGEjPoXI = transformedTextFieldState.m1668mapToTransformedGEjPoXI(jM1665mapFromTransformedjx7JFs);
        if (TextRange.getCollapsed-impl(jM1665mapFromTransformedjx7JFs) && TextRange.getCollapsed-impl(jM1668mapToTransformedGEjPoXI)) {
            indexTransformationType = IndexTransformationType.Untransformed;
        } else if (TextRange.getCollapsed-impl(jM1665mapFromTransformedjx7JFs) || TextRange.getCollapsed-impl(jM1668mapToTransformedGEjPoXI)) {
            indexTransformationType = (!TextRange.getCollapsed-impl(jM1665mapFromTransformedjx7JFs) || TextRange.getCollapsed-impl(jM1668mapToTransformedGEjPoXI)) ? IndexTransformationType.Deletion : IndexTransformationType.Insertion;
        } else {
            indexTransformationType = IndexTransformationType.Replacement;
        }
        int i3 = WhenMappings.$EnumSwitchMapping$0[indexTransformationType.ordinal()];
        if (i3 == 1) {
            return CursorAndWedgeAffinity.m1683constructorimpl(i, z ? WedgeAffinity.Start : WedgeAffinity.End);
        }
        if (i3 == 2) {
            return CursorAndWedgeAffinity.m1682constructorimpl(i);
        }
        if (i3 == 3) {
            return z ? CursorAndWedgeAffinity.m1683constructorimpl(TextRange.getEnd-impl(jM1668mapToTransformedGEjPoXI), WedgeAffinity.Start) : CursorAndWedgeAffinity.m1683constructorimpl(TextRange.getStart-impl(jM1668mapToTransformedGEjPoXI), WedgeAffinity.End);
        }
        if (i3 != 4) {
            throw new NoWhenBranchMatchedException();
        }
        if (z) {
            return i == TextRange.getStart-impl(jM1668mapToTransformedGEjPoXI) ? CursorAndWedgeAffinity.m1683constructorimpl(i, WedgeAffinity.Start) : CursorAndWedgeAffinity.m1683constructorimpl(TextRange.getEnd-impl(jM1668mapToTransformedGEjPoXI), WedgeAffinity.End);
        }
        return i == TextRange.getEnd-impl(jM1668mapToTransformedGEjPoXI) ? CursorAndWedgeAffinity.m1683constructorimpl(i, WedgeAffinity.End) : CursorAndWedgeAffinity.m1683constructorimpl(TextRange.getStart-impl(jM1668mapToTransformedGEjPoXI), WedgeAffinity.Start);
    }
}
