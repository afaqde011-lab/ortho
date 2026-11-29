package androidx.compose.foundation.text.input.internal;

import androidx.appcompat.R;
import androidx.compose.foundation.internal.InlineClassHelperKt;
import androidx.compose.foundation.text.input.TextFieldBuffer;
import androidx.compose.foundation.text.input.TextFieldBufferKt;
import androidx.compose.ui.text.AnnotatedString;
import androidx.compose.ui.text.TextRange;
import androidx.compose.ui.text.TextRangeKt;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.ranges.RangesKt;

/* JADX INFO: compiled from: ImeEditCommand.android.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000L\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\f\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\r\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a\u0018\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\u0002\u001a\u001c\u0010\u0005\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0000\u001a\u001c\u0010\f\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000bH\u0000\u001a\u001c\u0010\u000f\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000bH\u0000\u001a\f\u0010\u0010\u001a\u00020\u0006*\u00020\u0007H\u0000\u001a\u001c\u0010\u0011\u001a\u00020\u0006*\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u000bH\u0001\u001a$\u0010\u0015\u001a\u00020\u0006*\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u000b2\u0006\u0010\b\u001a\u00020\u0016H\u0001\u001a\u001c\u0010\u0017\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u000bH\u0000\u001a8\u0010\u0018\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u001a\b\u0002\u0010\u0019\u001a\u0014\u0012\u000e\u0012\f\u0012\u0004\u0012\u00020\u001c0\u001bj\u0002`\u001d\u0018\u00010\u001aH\u0000\u001a\u001c\u0010\u001e\u001a\u00020\u0006*\u00020\u00072\u0006\u0010\u0013\u001a\u00020\u000b2\u0006\u0010\u0014\u001a\u00020\u000bH\u0000¨\u0006\u001f"}, d2 = {"isSurrogatePair", "", "high", "", "low", "commitText", "", "Landroidx/compose/foundation/text/input/internal/ImeEditCommandScope;", "text", "", "newCursorPosition", "", "deleteSurroundingText", "lengthBeforeCursor", "lengthAfterCursor", "deleteSurroundingTextInCodePoints", "finishComposingText", "imeDelete", "Landroidx/compose/foundation/text/input/TextFieldBuffer;", "start", "end", "imeReplace", "", "setComposingRegion", "setComposingText", "annotations", "", "Landroidx/compose/ui/text/AnnotatedString$Range;", "Landroidx/compose/ui/text/AnnotatedString$Annotation;", "Landroidx/compose/foundation/text/input/PlacedAnnotation;", "setSelection", "foundation_release"}, k = 2, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
public final class ImeEditCommand_androidKt {
    public static final void commitText(ImeEditCommandScope imeEditCommandScope, final String str, final int i) {
        imeEditCommandScope.edit(new Function1<TextFieldBuffer, Unit>() { // from class: androidx.compose.foundation.text.input.internal.ImeEditCommand_androidKt.commitText.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((TextFieldBuffer) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(TextFieldBuffer textFieldBuffer) {
                TextRange composition = textFieldBuffer.getComposition();
                if (composition != null) {
                    ImeEditCommand_androidKt.imeReplace(textFieldBuffer, TextRange.getStart-impl(composition.unbox-impl()), TextRange.getEnd-impl(composition.unbox-impl()), str);
                } else {
                    ImeEditCommand_androidKt.imeReplace(textFieldBuffer, TextRange.getStart-impl(textFieldBuffer.getSelectionInChars()), TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars()), str);
                }
                int i2 = TextRange.getStart-impl(textFieldBuffer.getSelectionInChars());
                int i3 = i;
                textFieldBuffer.m1498setSelection5zctL8(TextRangeKt.TextRange(RangesKt.coerceIn(i3 > 0 ? (i2 + i3) - 1 : (i2 + i3) - str.length(), 0, textFieldBuffer.getLength())));
            }
        });
    }

    public static final void deleteSurroundingText(ImeEditCommandScope imeEditCommandScope, final int i, final int i2) {
        imeEditCommandScope.edit(new Function1<TextFieldBuffer, Unit>() { // from class: androidx.compose.foundation.text.input.internal.ImeEditCommand_androidKt.deleteSurroundingText.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((TextFieldBuffer) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(TextFieldBuffer textFieldBuffer) {
                int i3 = i;
                boolean z = i3 >= 0 && i2 >= 0;
                int i4 = i2;
                if (!z) {
                    InlineClassHelperKt.throwIllegalArgumentException("Expected lengthBeforeCursor and lengthAfterCursor to be non-negative, were " + i3 + " and " + i4 + " respectively.");
                }
                int i5 = TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars());
                int i6 = i2;
                int length = i5 + i6;
                if (((i5 ^ length) & (i6 ^ length)) < 0) {
                    length = textFieldBuffer.getLength();
                }
                ImeEditCommand_androidKt.imeDelete(textFieldBuffer, TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars()), Math.min(length, textFieldBuffer.getLength()));
                int i7 = TextRange.getStart-impl(textFieldBuffer.getSelectionInChars());
                int i8 = i;
                int i9 = i7 - i8;
                if (((i7 ^ i9) & (i8 ^ i7)) < 0) {
                    i9 = 0;
                }
                ImeEditCommand_androidKt.imeDelete(textFieldBuffer, Math.max(0, i9), TextRange.getStart-impl(textFieldBuffer.getSelectionInChars()));
            }
        });
    }

    public static final void deleteSurroundingTextInCodePoints(ImeEditCommandScope imeEditCommandScope, final int i, final int i2) {
        imeEditCommandScope.edit(new Function1<TextFieldBuffer, Unit>() { // from class: androidx.compose.foundation.text.input.internal.ImeEditCommand_androidKt.deleteSurroundingTextInCodePoints.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((TextFieldBuffer) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(TextFieldBuffer textFieldBuffer) {
                int i3 = i;
                boolean z = i3 >= 0 && i2 >= 0;
                int i4 = i2;
                if (!z) {
                    InlineClassHelperKt.throwIllegalArgumentException("Expected lengthBeforeCursor and lengthAfterCursor to be non-negative, were " + i3 + " and " + i4 + " respectively.");
                }
                int i5 = 0;
                for (int i6 = 0; i6 < i; i6++) {
                    int i7 = i5 + 1;
                    if (TextRange.getStart-impl(textFieldBuffer.getSelectionInChars()) <= i7) {
                        i5 = TextRange.getStart-impl(textFieldBuffer.getSelectionInChars());
                        break;
                    }
                    i5 = ImeEditCommand_androidKt.isSurrogatePair(textFieldBuffer.asCharSequence().charAt((TextRange.getStart-impl(textFieldBuffer.getSelectionInChars()) - i7) - 1), textFieldBuffer.asCharSequence().charAt(TextRange.getStart-impl(textFieldBuffer.getSelectionInChars()) - i7)) ? i5 + 2 : i7;
                }
                int length = 0;
                for (int i8 = 0; i8 < i2; i8++) {
                    int i9 = length + 1;
                    if (TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars()) + i9 >= textFieldBuffer.getLength()) {
                        length = textFieldBuffer.getLength() - TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars());
                        break;
                    }
                    length = ImeEditCommand_androidKt.isSurrogatePair(textFieldBuffer.asCharSequence().charAt((TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars()) + i9) - 1), textFieldBuffer.asCharSequence().charAt(TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars()) + i9)) ? length + 2 : i9;
                }
                ImeEditCommand_androidKt.imeDelete(textFieldBuffer, TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars()), TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars()) + length);
                ImeEditCommand_androidKt.imeDelete(textFieldBuffer, TextRange.getStart-impl(textFieldBuffer.getSelectionInChars()) - i5, TextRange.getStart-impl(textFieldBuffer.getSelectionInChars()));
            }
        });
    }

    public static final void finishComposingText(ImeEditCommandScope imeEditCommandScope) {
        imeEditCommandScope.edit(new Function1<TextFieldBuffer, Unit>() { // from class: androidx.compose.foundation.text.input.internal.ImeEditCommand_androidKt.finishComposingText.1
            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((TextFieldBuffer) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(TextFieldBuffer textFieldBuffer) {
                textFieldBuffer.commitComposition$foundation_release();
            }
        });
    }

    public static final void imeDelete(TextFieldBuffer textFieldBuffer, int i, int i2) {
        TextRange composition = textFieldBuffer.getComposition();
        int iMin = Math.min(i, i2);
        int iMax = Math.max(i, i2);
        TextFieldBufferKt.delete(textFieldBuffer, iMin, iMax);
        if (composition != null) {
            composition.unbox-impl();
            long jM1502adjustTextRangevJH6DeI = TextFieldBufferKt.m1502adjustTextRangevJH6DeI(composition.unbox-impl(), iMin, iMax, 0);
            if (TextRange.getCollapsed-impl(jM1502adjustTextRangevJH6DeI)) {
                textFieldBuffer.commitComposition$foundation_release();
            } else {
                TextFieldBuffer.setComposition$foundation_release$default(textFieldBuffer, TextRange.getMin-impl(jM1502adjustTextRangevJH6DeI), TextRange.getMax-impl(jM1502adjustTextRangevJH6DeI), null, 4, null);
            }
        }
    }

    public static final void imeReplace(TextFieldBuffer textFieldBuffer, int i, int i2, CharSequence charSequence) {
        int iMin = Math.min(i, i2);
        int iMax = Math.max(i, i2);
        int i3 = 0;
        int i4 = iMin;
        while (i4 < iMax && i3 < charSequence.length() && charSequence.charAt(i3) == textFieldBuffer.asCharSequence().charAt(i4)) {
            i3++;
            i4++;
        }
        int length = charSequence.length();
        while (iMax > i4 && length > i3 && charSequence.charAt(length - 1) == textFieldBuffer.asCharSequence().charAt(iMax - 1)) {
            length--;
            iMax--;
        }
        if (i4 == iMax && i3 == length) {
            textFieldBuffer.commitComposition$foundation_release();
            textFieldBuffer.clearHighlight$foundation_release();
        } else {
            textFieldBuffer.replace(i4, iMax, charSequence.subSequence(i3, length));
        }
        textFieldBuffer.m1498setSelection5zctL8(TextRangeKt.TextRange(iMin + charSequence.length()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean isSurrogatePair(char c, char c2) {
        return Character.isHighSurrogate(c) && Character.isLowSurrogate(c2);
    }

    public static final void setComposingRegion(ImeEditCommandScope imeEditCommandScope, final int i, final int i2) {
        imeEditCommandScope.edit(new Function1<TextFieldBuffer, Unit>() { // from class: androidx.compose.foundation.text.input.internal.ImeEditCommand_androidKt.setComposingRegion.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((TextFieldBuffer) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(TextFieldBuffer textFieldBuffer) {
                if (textFieldBuffer.hasComposition$foundation_release()) {
                    textFieldBuffer.commitComposition$foundation_release();
                }
                int iCoerceIn = RangesKt.coerceIn(i, 0, textFieldBuffer.getLength());
                int iCoerceIn2 = RangesKt.coerceIn(i2, 0, textFieldBuffer.getLength());
                if (iCoerceIn != iCoerceIn2) {
                    if (iCoerceIn < iCoerceIn2) {
                        TextFieldBuffer.setComposition$foundation_release$default(textFieldBuffer, iCoerceIn, iCoerceIn2, null, 4, null);
                    } else {
                        TextFieldBuffer.setComposition$foundation_release$default(textFieldBuffer, iCoerceIn2, iCoerceIn, null, 4, null);
                    }
                }
            }
        });
    }

    public static final void setComposingText(ImeEditCommandScope imeEditCommandScope, final String str, final int i, final List<AnnotatedString.Range<AnnotatedString.Annotation>> list) {
        imeEditCommandScope.edit(new Function1<TextFieldBuffer, Unit>() { // from class: androidx.compose.foundation.text.input.internal.ImeEditCommand_androidKt.setComposingText.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((TextFieldBuffer) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(TextFieldBuffer textFieldBuffer) {
                TextRange composition = textFieldBuffer.getComposition();
                if (composition != null) {
                    ImeEditCommand_androidKt.imeReplace(textFieldBuffer, TextRange.getStart-impl(composition.unbox-impl()), TextRange.getEnd-impl(composition.unbox-impl()), str);
                    if (str.length() > 0) {
                        textFieldBuffer.setComposition$foundation_release(TextRange.getStart-impl(composition.unbox-impl()), TextRange.getStart-impl(composition.unbox-impl()) + str.length(), list);
                    }
                } else {
                    int i2 = TextRange.getStart-impl(textFieldBuffer.getSelectionInChars());
                    ImeEditCommand_androidKt.imeReplace(textFieldBuffer, i2, TextRange.getEnd-impl(textFieldBuffer.getSelectionInChars()), str);
                    if (str.length() > 0) {
                        textFieldBuffer.setComposition$foundation_release(i2, str.length() + i2, list);
                    }
                }
                int i3 = TextRange.getStart-impl(textFieldBuffer.getSelectionInChars());
                int i4 = i;
                textFieldBuffer.m1498setSelection5zctL8(TextRangeKt.TextRange(RangesKt.coerceIn(i4 > 0 ? (i3 + i4) - 1 : (i3 + i4) - str.length(), 0, textFieldBuffer.getLength())));
            }
        });
    }

    public static /* synthetic */ void setComposingText$default(ImeEditCommandScope imeEditCommandScope, String str, int i, List list, int i2, Object obj) {
        if ((i2 & 4) != 0) {
            list = null;
        }
        setComposingText(imeEditCommandScope, str, i, list);
    }

    public static final void setSelection(final ImeEditCommandScope imeEditCommandScope, final int i, final int i2) {
        imeEditCommandScope.edit(new Function1<TextFieldBuffer, Unit>() { // from class: androidx.compose.foundation.text.input.internal.ImeEditCommand_androidKt.setSelection.1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((TextFieldBuffer) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(TextFieldBuffer textFieldBuffer) {
                long jMo1537mapToTransformedGEjPoXI = imeEditCommandScope.mo1537mapToTransformedGEjPoXI(TextRangeKt.TextRange(0, textFieldBuffer.getLength()));
                int i3 = i;
                int i4 = TextRange.getMin-impl(jMo1537mapToTransformedGEjPoXI);
                int i5 = TextRange.getMax-impl(jMo1537mapToTransformedGEjPoXI);
                if (i3 < i4) {
                    i3 = i4;
                }
                if (i3 <= i5) {
                    i5 = i3;
                }
                int i6 = i2;
                int i7 = TextRange.getMin-impl(jMo1537mapToTransformedGEjPoXI);
                int i8 = TextRange.getMax-impl(jMo1537mapToTransformedGEjPoXI);
                if (i6 < i7) {
                    i6 = i7;
                }
                if (i6 <= i8) {
                    i8 = i6;
                }
                textFieldBuffer.m1498setSelection5zctL8(imeEditCommandScope.mo1536mapFromTransformedGEjPoXI(TextRangeKt.TextRange(i5, i8)));
            }
        });
    }
}
