package androidx.compose.foundation.text;

import androidx.appcompat.R;
import androidx.compose.ui.input.key.Key;
import androidx.compose.ui.input.key.KeyEvent;
import androidx.compose.ui.input.key.KeyEvent_androidKt;
import kotlin.Metadata;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.PropertyReference1Impl;

/* JADX INFO: compiled from: KeyMapping.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000\u0018\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\u001a\u001c\u0010\u0004\u001a\u00020\u00012\u0012\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\b0\u0006H\u0000\"\u0014\u0010\u0000\u001a\u00020\u0001X\u0080\u0004¢\u0006\b\n\u0000\u001a\u0004\b\u0002\u0010\u0003¨\u0006\t"}, d2 = {"defaultKeyMapping", "Landroidx/compose/foundation/text/KeyMapping;", "getDefaultKeyMapping", "()Landroidx/compose/foundation/text/KeyMapping;", "commonKeyMapping", "shortcutModifier", "Lkotlin/Function1;", "Landroidx/compose/ui/input/key/KeyEvent;", "", "foundation_release"}, k = 2, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
public final class KeyMappingKt {
    private static final KeyMapping defaultKeyMapping;

    static {
        final KeyMapping keyMappingCommonKeyMapping = commonKeyMapping(new PropertyReference1Impl() { // from class: androidx.compose.foundation.text.KeyMappingKt$defaultKeyMapping$1
            public Object get(Object obj) {
                return Boolean.valueOf(KeyEvent_androidKt.m5860isCtrlPressedZmokQxo(((KeyEvent) obj).m5845unboximpl()));
            }
        });
        defaultKeyMapping = new KeyMapping() { // from class: androidx.compose.foundation.text.KeyMappingKt$defaultKeyMapping$2$1
            @Override // androidx.compose.foundation.text.KeyMapping
            /* JADX INFO: renamed from: map-ZmokQxo */
            public KeyCommand mo1356mapZmokQxo(android.view.KeyEvent event) {
                KeyCommand keyCommand = null;
                if (KeyEvent_androidKt.m5862isShiftPressedZmokQxo(event) && KeyEvent_androidKt.m5860isCtrlPressedZmokQxo(event)) {
                    long jM5856getKeyZmokQxo = KeyEvent_androidKt.m5856getKeyZmokQxo(event);
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1399getDirectionLeftEK5gGoQ())) {
                        keyCommand = KeyCommand.SELECT_LEFT_WORD;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1400getDirectionRightEK5gGoQ())) {
                        keyCommand = KeyCommand.SELECT_RIGHT_WORD;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1401getDirectionUpEK5gGoQ())) {
                        keyCommand = KeyCommand.SELECT_PREV_PARAGRAPH;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1398getDirectionDownEK5gGoQ())) {
                        keyCommand = KeyCommand.SELECT_NEXT_PARAGRAPH;
                    }
                } else if (KeyEvent_androidKt.m5860isCtrlPressedZmokQxo(event)) {
                    long jM5856getKeyZmokQxo2 = KeyEvent_androidKt.m5856getKeyZmokQxo(event);
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1399getDirectionLeftEK5gGoQ())) {
                        keyCommand = KeyCommand.LEFT_WORD;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1400getDirectionRightEK5gGoQ())) {
                        keyCommand = KeyCommand.RIGHT_WORD;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1401getDirectionUpEK5gGoQ())) {
                        keyCommand = KeyCommand.PREV_PARAGRAPH;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1398getDirectionDownEK5gGoQ())) {
                        keyCommand = KeyCommand.NEXT_PARAGRAPH;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1403getHEK5gGoQ())) {
                        keyCommand = KeyCommand.DELETE_PREV_CHAR;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1397getDeleteEK5gGoQ())) {
                        keyCommand = KeyCommand.DELETE_NEXT_WORD;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1393getBackspaceEK5gGoQ())) {
                        keyCommand = KeyCommand.DELETE_PREV_WORD;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1392getBackslashEK5gGoQ())) {
                        keyCommand = KeyCommand.DESELECT;
                    }
                } else if (KeyEvent_androidKt.m5862isShiftPressedZmokQxo(event)) {
                    long jM5856getKeyZmokQxo3 = KeyEvent_androidKt.m5856getKeyZmokQxo(event);
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1406getMoveHomeEK5gGoQ())) {
                        keyCommand = KeyCommand.SELECT_LINE_START;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1405getMoveEndEK5gGoQ())) {
                        keyCommand = KeyCommand.SELECT_LINE_END;
                    }
                } else if (KeyEvent_androidKt.m5859isAltPressedZmokQxo(event)) {
                    long jM5856getKeyZmokQxo4 = KeyEvent_androidKt.m5856getKeyZmokQxo(event);
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo4, MappedKeys.INSTANCE.m1393getBackspaceEK5gGoQ())) {
                        keyCommand = KeyCommand.DELETE_FROM_LINE_START;
                    } else if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo4, MappedKeys.INSTANCE.m1397getDeleteEK5gGoQ())) {
                        keyCommand = KeyCommand.DELETE_TO_LINE_END;
                    }
                }
                return keyCommand == null ? keyMappingCommonKeyMapping.mo1356mapZmokQxo(event) : keyCommand;
            }
        };
    }

    public static final KeyMapping commonKeyMapping(final Function1<? super KeyEvent, Boolean> function1) {
        return new KeyMapping() { // from class: androidx.compose.foundation.text.KeyMappingKt.commonKeyMapping.1
            @Override // androidx.compose.foundation.text.KeyMapping
            /* JADX INFO: renamed from: map-ZmokQxo */
            public KeyCommand mo1356mapZmokQxo(android.view.KeyEvent event) {
                if (((Boolean) function1.invoke(KeyEvent.m5839boximpl(event))).booleanValue() && KeyEvent_androidKt.m5862isShiftPressedZmokQxo(event)) {
                    if (Key.m5548equalsimpl0(KeyEvent_androidKt.m5856getKeyZmokQxo(event), MappedKeys.INSTANCE.m1415getZEK5gGoQ())) {
                        return KeyCommand.REDO;
                    }
                    return null;
                }
                if (((Boolean) function1.invoke(KeyEvent.m5839boximpl(event))).booleanValue()) {
                    long jM5856getKeyZmokQxo = KeyEvent_androidKt.m5856getKeyZmokQxo(event);
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1394getCEK5gGoQ()) ? true : Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1404getInsertEK5gGoQ())) {
                        return KeyCommand.COPY;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1412getVEK5gGoQ())) {
                        return KeyCommand.PASTE;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1413getXEK5gGoQ())) {
                        return KeyCommand.CUT;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1391getAEK5gGoQ())) {
                        return KeyCommand.SELECT_ALL;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1414getYEK5gGoQ())) {
                        return KeyCommand.REDO;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo, MappedKeys.INSTANCE.m1415getZEK5gGoQ())) {
                        return KeyCommand.UNDO;
                    }
                    return null;
                }
                if (KeyEvent_androidKt.m5860isCtrlPressedZmokQxo(event)) {
                    return null;
                }
                if (KeyEvent_androidKt.m5862isShiftPressedZmokQxo(event)) {
                    long jM5856getKeyZmokQxo2 = KeyEvent_androidKt.m5856getKeyZmokQxo(event);
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1399getDirectionLeftEK5gGoQ())) {
                        return KeyCommand.SELECT_LEFT_CHAR;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1400getDirectionRightEK5gGoQ())) {
                        return KeyCommand.SELECT_RIGHT_CHAR;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1401getDirectionUpEK5gGoQ())) {
                        return KeyCommand.SELECT_UP;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1398getDirectionDownEK5gGoQ())) {
                        return KeyCommand.SELECT_DOWN;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1409getPageUpEK5gGoQ())) {
                        return KeyCommand.SELECT_PAGE_UP;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1408getPageDownEK5gGoQ())) {
                        return KeyCommand.SELECT_PAGE_DOWN;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1406getMoveHomeEK5gGoQ())) {
                        return KeyCommand.SELECT_LINE_START;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1405getMoveEndEK5gGoQ())) {
                        return KeyCommand.SELECT_LINE_END;
                    }
                    if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo2, MappedKeys.INSTANCE.m1404getInsertEK5gGoQ())) {
                        return KeyCommand.PASTE;
                    }
                    return null;
                }
                long jM5856getKeyZmokQxo3 = KeyEvent_androidKt.m5856getKeyZmokQxo(event);
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1399getDirectionLeftEK5gGoQ())) {
                    return KeyCommand.LEFT_CHAR;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1400getDirectionRightEK5gGoQ())) {
                    return KeyCommand.RIGHT_CHAR;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1401getDirectionUpEK5gGoQ())) {
                    return KeyCommand.UP;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1398getDirectionDownEK5gGoQ())) {
                    return KeyCommand.DOWN;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1409getPageUpEK5gGoQ())) {
                    return KeyCommand.PAGE_UP;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1408getPageDownEK5gGoQ())) {
                    return KeyCommand.PAGE_DOWN;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1406getMoveHomeEK5gGoQ())) {
                    return KeyCommand.LINE_START;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1405getMoveEndEK5gGoQ())) {
                    return KeyCommand.LINE_END;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1402getEnterEK5gGoQ()) ? true : Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1407getNumPadEnterEK5gGoQ())) {
                    return KeyCommand.NEW_LINE;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1393getBackspaceEK5gGoQ())) {
                    return KeyCommand.DELETE_PREV_CHAR;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1397getDeleteEK5gGoQ())) {
                    return KeyCommand.DELETE_NEXT_CHAR;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1410getPasteEK5gGoQ())) {
                    return KeyCommand.PASTE;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1396getCutEK5gGoQ())) {
                    return KeyCommand.CUT;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1395getCopyEK5gGoQ())) {
                    return KeyCommand.COPY;
                }
                if (Key.m5548equalsimpl0(jM5856getKeyZmokQxo3, MappedKeys.INSTANCE.m1411getTabEK5gGoQ())) {
                    return KeyCommand.TAB;
                }
                return null;
            }
        };
    }

    public static final KeyMapping getDefaultKeyMapping() {
        return defaultKeyMapping;
    }
}
