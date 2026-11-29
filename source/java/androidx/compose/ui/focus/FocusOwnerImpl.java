package androidx.compose.ui.focus;

import android.os.Trace;
import android.view.KeyEvent;
import androidx.appcompat.R;
import androidx.autofill.HintConstants;
import androidx.collection.MutableLongSet;
import androidx.collection.MutableObjectList;
import androidx.compose.runtime.collection.MutableVector;
import androidx.compose.ui.ComposeUiFlags;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.graphics.Fields;
import androidx.compose.ui.input.key.KeyEventType;
import androidx.compose.ui.input.key.KeyEvent_androidKt;
import androidx.compose.ui.input.key.KeyInputModifierNode;
import androidx.compose.ui.input.key.SoftKeyboardInterceptionModifierNode;
import androidx.compose.ui.input.rotary.RotaryInputModifierNode;
import androidx.compose.ui.input.rotary.RotaryScrollEvent;
import androidx.compose.ui.internal.InlineClassHelperKt;
import androidx.compose.ui.node.DelegatableNode;
import androidx.compose.ui.node.DelegatableNodeKt;
import androidx.compose.ui.node.DelegatingNode;
import androidx.compose.ui.node.LayoutNode;
import androidx.compose.ui.node.ModifierNodeElement;
import androidx.compose.ui.node.NodeChain;
import androidx.compose.ui.node.NodeKind;
import androidx.compose.ui.platform.InspectorInfo;
import androidx.compose.ui.unit.LayoutDirection;
import java.util.ArrayList;
import kotlin.KotlinNothingValueException;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.MutablePropertyReference0Impl;
import kotlin.jvm.internal.PropertyReference0Impl;
import kotlin.jvm.internal.Ref;

/* JADX INFO: compiled from: FocusOwnerImpl.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000¬\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\b\u0000\u0018\u00002\u00020\u0001Bª\u0001\u0012\u0018\u0010\u0002\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u0004\u0012\u00020\u00050\u0003\u0012:\u0010\u0006\u001a6\u0012\u0015\u0012\u0013\u0018\u00010\b¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\u000b\u0012\u0015\u0012\u0013\u0018\u00010\f¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e0\u0007\u0012!\u0010\u000f\u001a\u001d\u0012\u0013\u0012\u00110\b¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\u000b\u0012\u0004\u0012\u00020\u000e0\u0003\u0012\f\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004\u0012\u000e\u0010\u0011\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\f0\u0004\u0012\f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\u0004¢\u0006\u0002\u0010\u0014J\u0010\u00108\u001a\u00020\u00052\u0006\u00109\u001a\u00020\u000eH\u0016J\u001a\u00108\u001a\u00020\u000e2\b\b\u0002\u0010:\u001a\u00020\u000e2\u0006\u0010;\u001a\u00020\u000eH\u0002J2\u00108\u001a\u00020\u000e2\u0006\u00109\u001a\u00020\u000e2\u0006\u0010;\u001a\u00020\u000e2\u0006\u0010<\u001a\u00020\u000e2\u0006\u0010\u000b\u001a\u00020\bH\u0016ø\u0001\u0000¢\u0006\u0004\b=\u0010>J\u001a\u0010?\u001a\u00020\u000e2\u0006\u0010@\u001a\u00020AH\u0016ø\u0001\u0000¢\u0006\u0004\bB\u0010CJ(\u0010D\u001a\u00020\u000e2\u0006\u0010@\u001a\u00020A2\f\u0010E\u001a\b\u0012\u0004\u0012\u00020\u000e0\u0004H\u0016ø\u0001\u0000¢\u0006\u0004\bF\u0010GJ\u001e\u0010H\u001a\u00020\u000e2\u0006\u0010I\u001a\u00020J2\f\u0010E\u001a\b\u0012\u0004\u0012\u00020\u000e0\u0004H\u0016J\n\u0010K\u001a\u0004\u0018\u00010\u0016H\u0002J:\u0010L\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000b\u001a\u00020\b2\b\u0010M\u001a\u0004\u0018\u00010\f2\u0012\u0010N\u001a\u000e\u0012\u0004\u0012\u00020\u0016\u0012\u0004\u0012\u00020\u000e0\u0003H\u0016ø\u0001\u0000¢\u0006\u0004\bO\u0010PJ\n\u0010Q\u001a\u0004\u0018\u00010\fH\u0016J\b\u0010R\u001a\u00020\u0005H\u0002J\u001a\u0010S\u001a\u00020\u000e2\u0006\u0010\u000b\u001a\u00020\bH\u0016ø\u0001\u0000¢\u0006\u0004\bT\u0010UJ\b\u0010V\u001a\u00020\u0005H\u0016J$\u0010W\u001a\u00020\u000e2\b\u0010\u000b\u001a\u0004\u0018\u00010\b2\b\u0010\r\u001a\u0004\u0018\u00010\fH\u0016ø\u0001\u0000¢\u0006\u0002\bXJ\u0010\u0010Y\u001a\u00020\u00052\u0006\u0010Z\u001a\u00020[H\u0016J\u0010\u0010Y\u001a\u00020\u00052\u0006\u0010Z\u001a\u00020\\H\u0016J\u0010\u0010Y\u001a\u00020\u00052\u0006\u0010Z\u001a\u00020\u0016H\u0016J\b\u0010]\u001a\u00020\u0005H\u0016J$\u0010^\u001a\u00020\u000e2\u0006\u0010\u000b\u001a\u00020\b2\b\u0010\r\u001a\u0004\u0018\u00010\fH\u0016ø\u0001\u0000¢\u0006\u0004\b_\u0010`J\u001a\u0010a\u001a\u00020\u000e2\u0006\u0010@\u001a\u00020AH\u0002ø\u0001\u0000¢\u0006\u0004\bb\u0010CJ\u000e\u0010c\u001a\u0004\u0018\u00010d*\u00020eH\u0002J3\u0010f\u001a\u0004\u0018\u0001Hg\"\n\b\u0000\u0010g\u0018\u0001*\u00020h*\u00020e2\f\u0010i\u001a\b\u0012\u0004\u0012\u0002Hg0jH\u0082\bø\u0001\u0000¢\u0006\u0004\bk\u0010lJg\u0010m\u001a\u00020\u0005\"\n\b\u0000\u0010g\u0018\u0001*\u00020e*\u00020e2\f\u0010i\u001a\b\u0012\u0004\u0012\u0002Hg0j2\u0012\u0010n\u001a\u000e\u0012\u0004\u0012\u0002Hg\u0012\u0004\u0012\u00020\u00050\u00032\f\u0010o\u001a\b\u0012\u0004\u0012\u00020\u00050\u00042\u0012\u0010p\u001a\u000e\u0012\u0004\u0012\u0002Hg\u0012\u0004\u0012\u00020\u00050\u0003H\u0082\bø\u0001\u0000¢\u0006\u0004\bq\u0010rR(\u0010\u0017\u001a\u0004\u0018\u00010\u00162\b\u0010\u0015\u001a\u0004\u0018\u00010\u0016@VX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u0019\"\u0004\b\u001a\u0010\u001bR\u000e\u0010\u001c\u001a\u00020\u001dX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u001e\u001a\u00020\u001fX\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b \u0010!R$\u0010\"\u001a\u00020\u000e2\u0006\u0010\u0015\u001a\u00020\u000e@VX\u0096\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\"\u0010#\"\u0004\b$\u0010%R\u0010\u0010&\u001a\u0004\u0018\u00010'X\u0082\u000e¢\u0006\u0002\n\u0000R\u001a\u0010(\u001a\b\u0012\u0004\u0012\u00020*0)X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b+\u0010,R\u0014\u0010-\u001a\u00020.X\u0096\u0004¢\u0006\b\n\u0000\u001a\u0004\b/\u00100R\u0014\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0011\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\f0\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00130\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R)\u0010\u000f\u001a\u001d\u0012\u0013\u0012\u00110\b¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\u000b\u0012\u0004\u0012\u00020\u000e0\u0003X\u0082\u0004¢\u0006\u0002\n\u0000RB\u0010\u0006\u001a6\u0012\u0015\u0012\u0013\u0018\u00010\b¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\u000b\u0012\u0015\u0012\u0013\u0018\u00010\f¢\u0006\f\b\t\u0012\b\b\n\u0012\u0004\b\b(\r\u0012\u0004\u0012\u00020\u000e0\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u00101\u001a\u00020\u0016X\u0080\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b2\u0010\u0019\"\u0004\b3\u0010\u001bR\u0014\u00104\u001a\u0002058VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b6\u00107\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006s"}, d2 = {"Landroidx/compose/ui/focus/FocusOwnerImpl;", "Landroidx/compose/ui/focus/FocusOwner;", "onRequestApplyChangesListener", "Lkotlin/Function1;", "Lkotlin/Function0;", "", "onRequestFocusForOwner", "Lkotlin/Function2;", "Landroidx/compose/ui/focus/FocusDirection;", "Lkotlin/ParameterName;", HintConstants.AUTOFILL_HINT_NAME, "focusDirection", "Landroidx/compose/ui/geometry/Rect;", "previouslyFocusedRect", "", "onMoveFocusInterop", "onClearFocusForOwner", "onFocusRectInterop", "onLayoutDirection", "Landroidx/compose/ui/unit/LayoutDirection;", "(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V", "value", "Landroidx/compose/ui/focus/FocusTargetNode;", "activeFocusTargetNode", "getActiveFocusTargetNode", "()Landroidx/compose/ui/focus/FocusTargetNode;", "setActiveFocusTargetNode", "(Landroidx/compose/ui/focus/FocusTargetNode;)V", "focusInvalidationManager", "Landroidx/compose/ui/focus/FocusInvalidationManager;", "focusTransactionManager", "Landroidx/compose/ui/focus/FocusTransactionManager;", "getFocusTransactionManager", "()Landroidx/compose/ui/focus/FocusTransactionManager;", "isFocusCaptured", "()Z", "setFocusCaptured", "(Z)V", "keysCurrentlyDown", "Landroidx/collection/MutableLongSet;", "listeners", "Landroidx/collection/MutableObjectList;", "Landroidx/compose/ui/focus/FocusListener;", "getListeners", "()Landroidx/collection/MutableObjectList;", "modifier", "Landroidx/compose/ui/Modifier;", "getModifier", "()Landroidx/compose/ui/Modifier;", "rootFocusNode", "getRootFocusNode$ui_release", "setRootFocusNode$ui_release", "rootState", "Landroidx/compose/ui/focus/FocusState;", "getRootState", "()Landroidx/compose/ui/focus/FocusState;", "clearFocus", "force", "forced", "refreshFocusEvents", "clearOwnerFocus", "clearFocus-I7lrPNg", "(ZZZI)Z", "dispatchInterceptedSoftKeyboardEvent", "keyEvent", "Landroidx/compose/ui/input/key/KeyEvent;", "dispatchInterceptedSoftKeyboardEvent-ZmokQxo", "(Landroid/view/KeyEvent;)Z", "dispatchKeyEvent", "onFocusedItem", "dispatchKeyEvent-YhN2O0w", "(Landroid/view/KeyEvent;Lkotlin/jvm/functions/Function0;)Z", "dispatchRotaryEvent", "event", "Landroidx/compose/ui/input/rotary/RotaryScrollEvent;", "findFocusTargetNode", "focusSearch", "focusedRect", "onFound", "focusSearch-ULY8qGw", "(ILandroidx/compose/ui/geometry/Rect;Lkotlin/jvm/functions/Function1;)Ljava/lang/Boolean;", "getFocusRect", "invalidateOwnerFocusState", "moveFocus", "moveFocus-3ESFkO8", "(I)Z", "releaseFocus", "requestFocusForOwner", "requestFocusForOwner-7o62pno", "scheduleInvalidation", "node", "Landroidx/compose/ui/focus/FocusEventModifierNode;", "Landroidx/compose/ui/focus/FocusPropertiesModifierNode;", "scheduleInvalidationForOwner", "takeFocus", "takeFocus-aToIllA", "(ILandroidx/compose/ui/geometry/Rect;)Z", "validateKeyEvent", "validateKeyEvent-ZmokQxo", "lastLocalKeyInputNode", "Landroidx/compose/ui/Modifier$Node;", "Landroidx/compose/ui/node/DelegatableNode;", "nearestAncestorIncludingSelf", "T", "", "type", "Landroidx/compose/ui/node/NodeKind;", "nearestAncestorIncludingSelf-64DMado", "(Landroidx/compose/ui/node/DelegatableNode;I)Ljava/lang/Object;", "traverseAncestorsIncludingSelf", "onPreVisit", "onVisit", "onPostVisit", "traverseAncestorsIncludingSelf-QFhIj7k", "(Landroidx/compose/ui/node/DelegatableNode;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;)V", "ui_release"}, k = 1, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
public final class FocusOwnerImpl implements FocusOwner {
    public static final int $stable = 8;
    private FocusTargetNode activeFocusTargetNode;
    private final FocusInvalidationManager focusInvalidationManager;
    private boolean isFocusCaptured;
    private MutableLongSet keysCurrentlyDown;
    private final Function0<Unit> onClearFocusForOwner;
    private final Function0<Rect> onFocusRectInterop;
    private final Function0<LayoutDirection> onLayoutDirection;
    private final Function1<FocusDirection, Boolean> onMoveFocusInterop;
    private final Function2<FocusDirection, Rect, Boolean> onRequestFocusForOwner;
    private FocusTargetNode rootFocusNode = new FocusTargetNode(Focusability.INSTANCE.m4385getNeverLCbbffg(), null, null, 6, null);
    private final FocusTransactionManager focusTransactionManager = new FocusTransactionManager();
    private final Modifier modifier = new ModifierNodeElement<FocusTargetNode>() { // from class: androidx.compose.ui.focus.FocusOwnerImpl$modifier$1
        @Override // androidx.compose.ui.node.ModifierNodeElement
        public FocusTargetNode create() {
            return this.this$0.getRootFocusNode();
        }

        @Override // androidx.compose.ui.node.ModifierNodeElement
        public boolean equals(Object other) {
            return other == this;
        }

        @Override // androidx.compose.ui.node.ModifierNodeElement
        public int hashCode() {
            return this.this$0.getRootFocusNode().hashCode();
        }

        @Override // androidx.compose.ui.node.ModifierNodeElement
        public void inspectableProperties(InspectorInfo inspectorInfo) {
            inspectorInfo.setName("RootFocusTarget");
        }

        @Override // androidx.compose.ui.node.ModifierNodeElement
        public void update(FocusTargetNode node) {
        }
    };
    private final MutableObjectList<FocusListener> listeners = new MutableObjectList<>(1);

    /* JADX INFO: compiled from: FocusOwnerImpl.kt */
    @Metadata(k = 3, mv = {1, 9, 0}, xi = R.styleable.AppCompatTheme_checkboxStyle)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[CustomDestinationResult.values().length];
            try {
                iArr[CustomDestinationResult.Redirected.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[CustomDestinationResult.Cancelled.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[CustomDestinationResult.RedirectCancelled.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[CustomDestinationResult.None.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public FocusOwnerImpl(Function1<? super Function0<Unit>, Unit> function1, Function2<? super FocusDirection, ? super Rect, Boolean> function2, Function1<? super FocusDirection, Boolean> function3, Function0<Unit> function0, Function0<Rect> function4, Function0<? extends LayoutDirection> function5) {
        this.onRequestFocusForOwner = function2;
        this.onMoveFocusInterop = function3;
        this.onClearFocusForOwner = function0;
        this.onFocusRectInterop = function4;
        this.onLayoutDirection = function5;
        this.focusInvalidationManager = new FocusInvalidationManager(function1, new FocusOwnerImpl$focusInvalidationManager$1(this), new PropertyReference0Impl(this) { // from class: androidx.compose.ui.focus.FocusOwnerImpl$focusInvalidationManager$2
            public Object get() {
                return ((FocusOwnerImpl) this.receiver).getRootState();
            }
        }, new MutablePropertyReference0Impl(this) { // from class: androidx.compose.ui.focus.FocusOwnerImpl$focusInvalidationManager$3
            public Object get() {
                return ((FocusOwnerImpl) this.receiver).getActiveFocusTargetNode();
            }

            public void set(Object obj) {
                ((FocusOwnerImpl) this.receiver).setActiveFocusTargetNode((FocusTargetNode) obj);
            }
        });
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    private final boolean clearFocus(boolean forced, boolean refreshFocusEvents) throws KotlinNothingValueException {
        NodeChain nodes;
        if (getActiveFocusTargetNode() == null) {
            return true;
        }
        if (getIsFocusCaptured() && !forced) {
            return false;
        }
        FocusTargetNode activeFocusTargetNode = getActiveFocusTargetNode();
        setActiveFocusTargetNode(null);
        if (refreshFocusEvents && activeFocusTargetNode != null) {
            activeFocusTargetNode.dispatchFocusCallbacks$ui_release(getIsFocusCaptured() ? FocusStateImpl.Captured : FocusStateImpl.Active, FocusStateImpl.Inactive);
            FocusTargetNode focusTargetNode = activeFocusTargetNode;
            int iM6550constructorimpl = NodeKind.m6550constructorimpl(Fields.RotationZ);
            if (!focusTargetNode.getNode().getIsAttached()) {
                InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
            }
            Modifier.Node parent = focusTargetNode.getNode().getParent();
            LayoutNode layoutNodeRequireLayoutNode = DelegatableNodeKt.requireLayoutNode(focusTargetNode);
            while (layoutNodeRequireLayoutNode != null) {
                if ((layoutNodeRequireLayoutNode.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl) != 0) {
                    while (parent != null) {
                        if ((parent.getKindSet() & iM6550constructorimpl) != 0) {
                            MutableVector mutableVector = null;
                            Modifier.Node nodePop = parent;
                            while (nodePop != null) {
                                if (nodePop instanceof FocusTargetNode) {
                                    ((FocusTargetNode) nodePop).dispatchFocusCallbacks$ui_release(FocusStateImpl.ActiveParent, FocusStateImpl.Inactive);
                                } else if ((nodePop.getKindSet() & iM6550constructorimpl) != 0 && (nodePop instanceof DelegatingNode)) {
                                    int i = 0;
                                    for (Modifier.Node delegate = ((DelegatingNode) nodePop).getDelegate(); delegate != null; delegate = delegate.getChild()) {
                                        if ((delegate.getKindSet() & iM6550constructorimpl) != 0) {
                                            i++;
                                            if (i == 1) {
                                                nodePop = delegate;
                                            } else {
                                                if (mutableVector == null) {
                                                    mutableVector = new MutableVector(new Modifier.Node[16], 0);
                                                }
                                                if (nodePop != null) {
                                                    if (mutableVector != null) {
                                                        mutableVector.add(nodePop);
                                                    }
                                                    nodePop = null;
                                                }
                                                if (mutableVector != null) {
                                                    mutableVector.add(delegate);
                                                }
                                            }
                                        }
                                    }
                                    if (i == 1) {
                                    }
                                }
                                nodePop = DelegatableNodeKt.pop(mutableVector);
                            }
                        }
                        parent = parent.getParent();
                    }
                }
                layoutNodeRequireLayoutNode = layoutNodeRequireLayoutNode.getParent$ui_release();
                parent = (layoutNodeRequireLayoutNode == null || (nodes = layoutNodeRequireLayoutNode.getNodes()) == null) ? null : nodes.getTail();
            }
        }
        return true;
    }

    static /* synthetic */ boolean clearFocus$default(FocusOwnerImpl focusOwnerImpl, boolean z, boolean z2, int i, Object obj) {
        if ((i & 1) != 0) {
            z = false;
        }
        return focusOwnerImpl.clearFocus(z, z2);
    }

    private final FocusTargetNode findFocusTargetNode() {
        return FocusTraversalKt.findActiveFocusNode(this.rootFocusNode);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void invalidateOwnerFocusState() {
        if ((ComposeUiFlags.isTrackFocusEnabled && getActiveFocusTargetNode() == null) || this.rootFocusNode.getFocusState() == FocusStateImpl.Inactive) {
            this.onClearFocusForOwner.invoke();
        }
    }

    private final Modifier.Node lastLocalKeyInputNode(DelegatableNode delegatableNode) {
        int iM6550constructorimpl = NodeKind.m6550constructorimpl(Fields.RotationZ) | NodeKind.m6550constructorimpl(Fields.Shape);
        if (!delegatableNode.getNode().getIsAttached()) {
            InlineClassHelperKt.throwIllegalStateException("visitLocalDescendants called on an unattached node");
        }
        Modifier.Node node = delegatableNode.getNode();
        Modifier.Node node2 = null;
        if ((node.getAggregateChildKindSet() & iM6550constructorimpl) != 0) {
            for (Modifier.Node child = node.getChild(); child != null; child = child.getChild()) {
                if ((child.getKindSet() & iM6550constructorimpl) != 0) {
                    if ((NodeKind.m6550constructorimpl(Fields.RotationZ) & child.getKindSet()) != 0) {
                        return node2;
                    }
                    node2 = child;
                }
            }
        }
        return node2;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX INFO: renamed from: nearestAncestorIncludingSelf-64DMado, reason: not valid java name */
    private final /* synthetic */ <T> T m4348nearestAncestorIncludingSelf64DMado(DelegatableNode delegatableNode, int i) throws KotlinNothingValueException {
        NodeChain nodes;
        if (!delegatableNode.getNode().getIsAttached()) {
            InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
        }
        Modifier.Node node = delegatableNode.getNode();
        LayoutNode layoutNodeRequireLayoutNode = DelegatableNodeKt.requireLayoutNode(delegatableNode);
        while (layoutNodeRequireLayoutNode != null) {
            if ((layoutNodeRequireLayoutNode.getNodes().getHead().getAggregateChildKindSet() & i) != 0) {
                while (node != null) {
                    if ((node.getKindSet() & i) != 0) {
                        Object obj = (T) node;
                        MutableVector mutableVector = null;
                        while (obj != null) {
                            Intrinsics.reifiedOperationMarker(3, "T");
                            if (obj instanceof Object) {
                                return (T) obj;
                            }
                            if ((((Modifier.Node) obj).getKindSet() & i) != 0 && (obj instanceof DelegatingNode)) {
                                int i2 = 0;
                                for (Modifier.Node delegate = obj.getDelegate(); delegate != null; delegate = delegate.getChild()) {
                                    if ((delegate.getKindSet() & i) != 0) {
                                        i2++;
                                        if (i2 == 1) {
                                            obj = (T) delegate;
                                        } else {
                                            if (mutableVector == null) {
                                                mutableVector = new MutableVector(new Modifier.Node[16], 0);
                                            }
                                            if (obj != null) {
                                                if (mutableVector != null) {
                                                    mutableVector.add(obj);
                                                }
                                                obj = (T) null;
                                            }
                                            if (mutableVector != null) {
                                                mutableVector.add(delegate);
                                            }
                                        }
                                    }
                                }
                                if (i2 == 1) {
                                }
                            }
                            obj = (T) DelegatableNodeKt.pop(mutableVector);
                        }
                    }
                    node = node.getParent();
                }
            }
            layoutNodeRequireLayoutNode = layoutNodeRequireLayoutNode.getParent$ui_release();
            node = (layoutNodeRequireLayoutNode == null || (nodes = layoutNodeRequireLayoutNode.getNodes()) == null) ? null : nodes.getTail();
        }
        return null;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX INFO: renamed from: traverseAncestorsIncludingSelf-QFhIj7k, reason: not valid java name */
    private final /* synthetic */ <T extends DelegatableNode> void m4349traverseAncestorsIncludingSelfQFhIj7k(DelegatableNode delegatableNode, int i, Function1<? super T, Unit> function1, Function0<Unit> function0, Function1<? super T, Unit> function2) throws KotlinNothingValueException {
        int i2;
        int size;
        NodeChain nodes;
        if (!delegatableNode.getNode().getIsAttached()) {
            InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
        }
        Modifier.Node parent = delegatableNode.getNode().getParent();
        LayoutNode layoutNodeRequireLayoutNode = DelegatableNodeKt.requireLayoutNode(delegatableNode);
        ArrayList arrayList = null;
        while (true) {
            if (layoutNodeRequireLayoutNode == null) {
                break;
            }
            if ((layoutNodeRequireLayoutNode.getNodes().getHead().getAggregateChildKindSet() & i) != 0) {
                while (parent != null) {
                    if ((parent.getKindSet() & i) != 0) {
                        Modifier.Node nodePop = parent;
                        MutableVector mutableVector = null;
                        while (nodePop != null) {
                            Intrinsics.reifiedOperationMarker(3, "T");
                            if (nodePop instanceof Object) {
                                if (arrayList == null) {
                                    arrayList = new ArrayList();
                                }
                                arrayList.add(nodePop);
                            } else if ((nodePop.getKindSet() & i) != 0 && (nodePop instanceof DelegatingNode)) {
                                int i3 = 0;
                                for (Modifier.Node delegate = ((DelegatingNode) nodePop).getDelegate(); delegate != null; delegate = delegate.getChild()) {
                                    if ((delegate.getKindSet() & i) != 0) {
                                        i3++;
                                        if (i3 == 1) {
                                            nodePop = delegate;
                                        } else {
                                            if (mutableVector == null) {
                                                mutableVector = new MutableVector(new Modifier.Node[16], 0);
                                            }
                                            if (nodePop != null) {
                                                if (mutableVector != null) {
                                                    mutableVector.add(nodePop);
                                                }
                                                nodePop = null;
                                            }
                                            if (mutableVector != null) {
                                                mutableVector.add(delegate);
                                            }
                                        }
                                    }
                                }
                                if (i3 == 1) {
                                }
                            }
                            nodePop = DelegatableNodeKt.pop(mutableVector);
                        }
                    }
                    parent = parent.getParent();
                }
            }
            layoutNodeRequireLayoutNode = layoutNodeRequireLayoutNode.getParent$ui_release();
            parent = (layoutNodeRequireLayoutNode == null || (nodes = layoutNodeRequireLayoutNode.getNodes()) == null) ? null : nodes.getTail();
        }
        if (arrayList != null && (size = arrayList.size() - 1) >= 0) {
            while (true) {
                int i4 = size - 1;
                function1.invoke(arrayList.get(size));
                if (i4 < 0) {
                    break;
                } else {
                    size = i4;
                }
            }
        }
        Modifier.Node node = delegatableNode.getNode();
        MutableVector mutableVector2 = null;
        while (node != null) {
            Intrinsics.reifiedOperationMarker(3, "T");
            if (node instanceof Object) {
                function1.invoke(node);
            } else if ((node.getKindSet() & i) != 0 && (node instanceof DelegatingNode)) {
                int i5 = 0;
                for (Modifier.Node delegate2 = ((DelegatingNode) node).getDelegate(); delegate2 != null; delegate2 = delegate2.getChild()) {
                    if ((delegate2.getKindSet() & i) != 0) {
                        i5++;
                        if (i5 == 1) {
                            node = delegate2;
                        } else {
                            if (mutableVector2 == null) {
                                mutableVector2 = new MutableVector(new Modifier.Node[16], 0);
                            }
                            if (node != null) {
                                if (mutableVector2 != null) {
                                    mutableVector2.add(node);
                                }
                                node = null;
                            }
                            if (mutableVector2 != null) {
                                mutableVector2.add(delegate2);
                            }
                        }
                    }
                }
                if (i5 == 1) {
                }
            }
            node = DelegatableNodeKt.pop(mutableVector2);
        }
        function0.invoke();
        Modifier.Node node2 = delegatableNode.getNode();
        MutableVector mutableVector3 = null;
        while (node2 != null) {
            Intrinsics.reifiedOperationMarker(3, "T");
            if (node2 instanceof Object) {
                function2.invoke(node2);
            } else if ((node2.getKindSet() & i) != 0 && (node2 instanceof DelegatingNode)) {
                int i6 = 0;
                for (Modifier.Node delegate3 = ((DelegatingNode) node2).getDelegate(); delegate3 != null; delegate3 = delegate3.getChild()) {
                    if ((delegate3.getKindSet() & i) != 0) {
                        i6++;
                        if (i6 == 1) {
                            node2 = delegate3;
                        } else {
                            if (mutableVector3 == null) {
                                mutableVector3 = new MutableVector(new Modifier.Node[16], 0);
                            }
                            if (node2 != null) {
                                if (mutableVector3 != null) {
                                    mutableVector3.add(node2);
                                }
                                node2 = null;
                            }
                            if (mutableVector3 != null) {
                                mutableVector3.add(delegate3);
                            }
                        }
                    }
                }
                if (i6 == 1) {
                }
            }
            node2 = DelegatableNodeKt.pop(mutableVector3);
        }
        if (arrayList != null) {
            int size2 = arrayList.size();
            for (i2 = 0; i2 < size2; i2++) {
                function2.invoke(arrayList.get(i2));
            }
        }
    }

    /* JADX INFO: renamed from: validateKeyEvent-ZmokQxo, reason: not valid java name */
    private final boolean m4350validateKeyEventZmokQxo(KeyEvent keyEvent) {
        long jM5856getKeyZmokQxo = KeyEvent_androidKt.m5856getKeyZmokQxo(keyEvent);
        int iM5857getTypeZmokQxo = KeyEvent_androidKt.m5857getTypeZmokQxo(keyEvent);
        if (KeyEventType.m5849equalsimpl0(iM5857getTypeZmokQxo, KeyEventType.INSTANCE.m5853getKeyDownCS__XNY())) {
            MutableLongSet mutableLongSet = this.keysCurrentlyDown;
            if (mutableLongSet == null) {
                mutableLongSet = new MutableLongSet(3);
                this.keysCurrentlyDown = mutableLongSet;
            }
            mutableLongSet.plusAssign(jM5856getKeyZmokQxo);
        } else if (KeyEventType.m5849equalsimpl0(iM5857getTypeZmokQxo, KeyEventType.INSTANCE.m5854getKeyUpCS__XNY())) {
            MutableLongSet mutableLongSet2 = this.keysCurrentlyDown;
            if (mutableLongSet2 == null || !mutableLongSet2.contains(jM5856getKeyZmokQxo)) {
                return false;
            }
            MutableLongSet mutableLongSet3 = this.keysCurrentlyDown;
            if (mutableLongSet3 != null) {
                mutableLongSet3.remove(jM5856getKeyZmokQxo);
            }
        }
        return true;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    @Override // androidx.compose.ui.focus.FocusManager
    public void clearFocus(boolean force) throws NoWhenBranchMatchedException, KotlinNothingValueException {
        mo4339clearFocusI7lrPNg(force, true, true, FocusDirection.INSTANCE.m4329getExitdhqQ8s());
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    /* JADX WARN: Code duplicated, block: B:27:0x0064 A[Catch: all -> 0x0078, TRY_LEAVE, TryCatch #0 {all -> 0x0078, blocks: (B:16:0x0039, B:18:0x003f, B:19:0x0042, B:21:0x0047, B:23:0x0050, B:27:0x0064), top: B:37:0x0039 }] */
    @Override // androidx.compose.ui.focus.FocusOwner
    /* JADX INFO: renamed from: clearFocus-I7lrPNg */
    public boolean mo4339clearFocusI7lrPNg(boolean force, boolean refreshFocusEvents, boolean clearOwnerFocus, int focusDirection) throws NoWhenBranchMatchedException, KotlinNothingValueException {
        boolean zClearFocus = false;
        if (!ComposeUiFlags.isTrackFocusEnabled) {
            FocusTransactionManager focusTransactionManager = getFocusTransactionManager();
            FocusOwnerImpl$clearFocus$clearedFocusSuccessfully$1 focusOwnerImpl$clearFocus$clearedFocusSuccessfully$1 = new Function0<Unit>() { // from class: androidx.compose.ui.focus.FocusOwnerImpl$clearFocus$clearedFocusSuccessfully$1
                public /* bridge */ /* synthetic */ Object invoke() {
                    m4351invoke();
                    return Unit.INSTANCE;
                }

                /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
                public final void m4351invoke() {
                }
            };
            try {
                if (focusTransactionManager.getOngoingTransaction()) {
                    focusTransactionManager.cancelTransaction();
                }
                focusTransactionManager.beginTransaction();
                if (focusOwnerImpl$clearFocus$clearedFocusSuccessfully$1 != null) {
                    focusTransactionManager.cancellationListener.add(focusOwnerImpl$clearFocus$clearedFocusSuccessfully$1);
                }
                if (force) {
                    zClearFocus = FocusTransactionsKt.clearFocus(this.rootFocusNode, force, refreshFocusEvents);
                } else {
                    int i = WhenMappings.$EnumSwitchMapping$0[FocusTransactionsKt.m4369performCustomClearFocusMxy_nc0(this.rootFocusNode, focusDirection).ordinal()];
                    if (i != 1 && i != 2 && i != 3) {
                        zClearFocus = FocusTransactionsKt.clearFocus(this.rootFocusNode, force, refreshFocusEvents);
                    }
                }
                focusTransactionManager.commitTransaction();
            } catch (Throwable th) {
                focusTransactionManager.commitTransaction();
                throw th;
            }
        } else if (force) {
            zClearFocus = clearFocus(force, refreshFocusEvents);
        } else {
            int i2 = WhenMappings.$EnumSwitchMapping$0[FocusTransactionsKt.m4369performCustomClearFocusMxy_nc0(this.rootFocusNode, focusDirection).ordinal()];
            if (i2 != 1 && i2 != 2 && i2 != 3) {
                if (i2 != 4) {
                    throw new NoWhenBranchMatchedException();
                }
                zClearFocus = clearFocus(force, refreshFocusEvents);
            }
        }
        if (zClearFocus && clearOwnerFocus) {
            this.onClearFocusForOwner.invoke();
        }
        return zClearFocus;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r11v16 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r2v15, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v16 */
    /* JADX WARN: Type inference failed for: r2v17 */
    /* JADX WARN: Type inference failed for: r2v18 */
    /* JADX WARN: Type inference failed for: r2v19 */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r2v24, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r2v25 */
    /* JADX WARN: Type inference failed for: r2v26 */
    /* JADX WARN: Type inference failed for: r2v27 */
    /* JADX WARN: Type inference failed for: r2v28 */
    /* JADX WARN: Type inference failed for: r2v4, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r2v44 */
    /* JADX WARN: Type inference failed for: r2v45 */
    /* JADX WARN: Type inference failed for: r2v46 */
    /* JADX WARN: Type inference failed for: r2v47 */
    /* JADX WARN: Type inference failed for: r2v5, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r2v6, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r2v7, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r8v13 */
    /* JADX WARN: Type inference failed for: r8v4 */
    /* JADX WARN: Type inference failed for: r9v16 */
    /* JADX WARN: Type inference failed for: r9v17, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r9v18 */
    /* JADX WARN: Type inference failed for: r9v19, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r9v20, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r9v21 */
    /* JADX WARN: Type inference failed for: r9v22 */
    /* JADX WARN: Type inference failed for: r9v23 */
    /* JADX WARN: Type inference failed for: r9v24 */
    /* JADX WARN: Type inference failed for: r9v25 */
    /* JADX WARN: Type inference failed for: r9v26 */
    /* JADX WARN: Type inference failed for: r9v7 */
    /* JADX WARN: Type inference failed for: r9v8 */
    @Override // androidx.compose.ui.focus.FocusOwner
    /* JADX INFO: renamed from: dispatchInterceptedSoftKeyboardEvent-ZmokQxo */
    public boolean mo4340dispatchInterceptedSoftKeyboardEventZmokQxo(KeyEvent keyEvent) throws KotlinNothingValueException {
        SoftKeyboardInterceptionModifierNode softKeyboardInterceptionModifierNode;
        int size;
        NodeChain nodes;
        ?? Pop;
        NodeChain nodes2;
        if (this.focusInvalidationManager.hasPendingInvalidation()) {
            System.out.println((Object) "FocusRelatedWarning: Dispatching intercepted soft keyboard event while the focus system is invalidated.");
            return false;
        }
        FocusTargetNode focusTargetNodeFindActiveFocusNode = FocusTraversalKt.findActiveFocusNode(this.rootFocusNode);
        if (focusTargetNodeFindActiveFocusNode != null) {
            FocusTargetNode focusTargetNode = focusTargetNodeFindActiveFocusNode;
            int iM6550constructorimpl = NodeKind.m6550constructorimpl(Fields.RenderEffect);
            if (!focusTargetNode.getNode().getIsAttached()) {
                InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
            }
            Modifier.Node node = focusTargetNode.getNode();
            LayoutNode layoutNodeRequireLayoutNode = DelegatableNodeKt.requireLayoutNode(focusTargetNode);
            loop0: while (true) {
                if (layoutNodeRequireLayoutNode == null) {
                    Pop = 0;
                    break;
                }
                if ((layoutNodeRequireLayoutNode.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl) != 0) {
                    while (node != null) {
                        if ((node.getKindSet() & iM6550constructorimpl) != 0) {
                            MutableVector mutableVector = null;
                            Pop = node;
                            while (Pop != 0) {
                                if (Pop instanceof SoftKeyboardInterceptionModifierNode) {
                                    break loop0;
                                }
                                if ((Pop.getKindSet() & iM6550constructorimpl) != 0 && (Pop instanceof DelegatingNode)) {
                                    Modifier.Node delegate = ((DelegatingNode) Pop).getDelegate();
                                    int i = 0;
                                    Pop = Pop;
                                    while (delegate != null) {
                                        if ((delegate.getKindSet() & iM6550constructorimpl) != 0) {
                                            i++;
                                            if (i == 1) {
                                                Pop = delegate;
                                            } else {
                                                if (mutableVector == null) {
                                                    mutableVector = new MutableVector(new Modifier.Node[16], 0);
                                                }
                                                if (Pop != 0) {
                                                    if (mutableVector != null) {
                                                        mutableVector.add(Pop);
                                                    }
                                                    Pop = 0;
                                                }
                                                if (mutableVector != null) {
                                                    mutableVector.add(delegate);
                                                }
                                            }
                                        }
                                        delegate = delegate.getChild();
                                        Pop = Pop;
                                    }
                                    if (i == 1) {
                                    }
                                }
                                Pop = DelegatableNodeKt.pop(mutableVector);
                            }
                        }
                        node = node.getParent();
                    }
                }
                layoutNodeRequireLayoutNode = layoutNodeRequireLayoutNode.getParent$ui_release();
                node = (layoutNodeRequireLayoutNode == null || (nodes2 = layoutNodeRequireLayoutNode.getNodes()) == null) ? null : nodes2.getTail();
            }
            softKeyboardInterceptionModifierNode = (SoftKeyboardInterceptionModifierNode) Pop;
        } else {
            softKeyboardInterceptionModifierNode = null;
        }
        if (softKeyboardInterceptionModifierNode != null) {
            SoftKeyboardInterceptionModifierNode softKeyboardInterceptionModifierNode2 = softKeyboardInterceptionModifierNode;
            int iM6550constructorimpl2 = NodeKind.m6550constructorimpl(Fields.RenderEffect);
            if (!softKeyboardInterceptionModifierNode2.getNode().getIsAttached()) {
                InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
            }
            Modifier.Node parent = softKeyboardInterceptionModifierNode2.getNode().getParent();
            LayoutNode layoutNodeRequireLayoutNode2 = DelegatableNodeKt.requireLayoutNode(softKeyboardInterceptionModifierNode2);
            ArrayList arrayList = null;
            while (layoutNodeRequireLayoutNode2 != null) {
                if ((layoutNodeRequireLayoutNode2.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl2) != 0) {
                    while (parent != null) {
                        if ((parent.getKindSet() & iM6550constructorimpl2) != 0) {
                            Modifier.Node nodePop = parent;
                            MutableVector mutableVector2 = null;
                            while (nodePop != null) {
                                if (nodePop instanceof SoftKeyboardInterceptionModifierNode) {
                                    if (arrayList == null) {
                                        arrayList = new ArrayList();
                                    }
                                    arrayList.add(nodePop);
                                } else if ((nodePop.getKindSet() & iM6550constructorimpl2) != 0 && (nodePop instanceof DelegatingNode)) {
                                    int i2 = 0;
                                    for (Modifier.Node delegate2 = ((DelegatingNode) nodePop).getDelegate(); delegate2 != null; delegate2 = delegate2.getChild()) {
                                        if ((delegate2.getKindSet() & iM6550constructorimpl2) != 0) {
                                            i2++;
                                            if (i2 == 1) {
                                                nodePop = delegate2;
                                            } else {
                                                if (mutableVector2 == null) {
                                                    mutableVector2 = new MutableVector(new Modifier.Node[16], 0);
                                                }
                                                if (nodePop != null) {
                                                    if (mutableVector2 != null) {
                                                        mutableVector2.add(nodePop);
                                                    }
                                                    nodePop = null;
                                                }
                                                if (mutableVector2 != null) {
                                                    mutableVector2.add(delegate2);
                                                }
                                            }
                                        }
                                    }
                                    if (i2 == 1) {
                                    }
                                }
                                nodePop = DelegatableNodeKt.pop(mutableVector2);
                            }
                        }
                        parent = parent.getParent();
                    }
                }
                layoutNodeRequireLayoutNode2 = layoutNodeRequireLayoutNode2.getParent$ui_release();
                parent = (layoutNodeRequireLayoutNode2 == null || (nodes = layoutNodeRequireLayoutNode2.getNodes()) == null) ? null : nodes.getTail();
            }
            if (arrayList != null && (size = arrayList.size() - 1) >= 0) {
                while (true) {
                    int i3 = size - 1;
                    if (((SoftKeyboardInterceptionModifierNode) arrayList.get(size)).mo5544onPreInterceptKeyBeforeSoftKeyboardZmokQxo(keyEvent)) {
                        return true;
                    }
                    if (i3 < 0) {
                        break;
                    }
                    size = i3;
                }
            }
            ?? node2 = softKeyboardInterceptionModifierNode2.getNode();
            MutableVector mutableVector3 = null;
            while (node2 != 0) {
                if (node2 instanceof SoftKeyboardInterceptionModifierNode) {
                    if (((SoftKeyboardInterceptionModifierNode) node2).mo5544onPreInterceptKeyBeforeSoftKeyboardZmokQxo(keyEvent)) {
                        return true;
                    }
                } else if ((node2.getKindSet() & iM6550constructorimpl2) != 0 && (node2 instanceof DelegatingNode)) {
                    Modifier.Node delegate3 = ((DelegatingNode) node2).getDelegate();
                    int i4 = 0;
                    node2 = node2;
                    while (delegate3 != null) {
                        if ((delegate3.getKindSet() & iM6550constructorimpl2) != 0) {
                            i4++;
                            if (i4 == 1) {
                                node2 = delegate3;
                            } else {
                                if (mutableVector3 == null) {
                                    mutableVector3 = new MutableVector(new Modifier.Node[16], 0);
                                }
                                if (node2 != 0) {
                                    if (mutableVector3 != null) {
                                        mutableVector3.add(node2);
                                    }
                                    node2 = 0;
                                }
                                if (mutableVector3 != null) {
                                    mutableVector3.add(delegate3);
                                }
                            }
                        }
                        delegate3 = delegate3.getChild();
                        node2 = node2;
                    }
                    if (i4 == 1) {
                    }
                }
                node2 = DelegatableNodeKt.pop(mutableVector3);
            }
            ?? node3 = softKeyboardInterceptionModifierNode2.getNode();
            MutableVector mutableVector4 = null;
            while (node3 != 0) {
                if (node3 instanceof SoftKeyboardInterceptionModifierNode) {
                    if (((SoftKeyboardInterceptionModifierNode) node3).mo5543onInterceptKeyBeforeSoftKeyboardZmokQxo(keyEvent)) {
                        return true;
                    }
                } else if ((node3.getKindSet() & iM6550constructorimpl2) != 0 && (node3 instanceof DelegatingNode)) {
                    Modifier.Node delegate4 = ((DelegatingNode) node3).getDelegate();
                    int i5 = 0;
                    node3 = node3;
                    while (delegate4 != null) {
                        if ((delegate4.getKindSet() & iM6550constructorimpl2) != 0) {
                            i5++;
                            if (i5 == 1) {
                                node3 = delegate4;
                            } else {
                                if (mutableVector4 == null) {
                                    mutableVector4 = new MutableVector(new Modifier.Node[16], 0);
                                }
                                if (node3 != 0) {
                                    if (mutableVector4 != null) {
                                        mutableVector4.add(node3);
                                    }
                                    node3 = 0;
                                }
                                if (mutableVector4 != null) {
                                    mutableVector4.add(delegate4);
                                }
                            }
                        }
                        delegate4 = delegate4.getChild();
                        node3 = node3;
                    }
                    if (i5 == 1) {
                    }
                }
                node3 = DelegatableNodeKt.pop(mutableVector4);
            }
            if (arrayList != null) {
                int size2 = arrayList.size();
                for (int i6 = 0; i6 < size2; i6++) {
                    if (((SoftKeyboardInterceptionModifierNode) arrayList.get(i6)).mo5543onInterceptKeyBeforeSoftKeyboardZmokQxo(keyEvent)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:115:0x01a3 A[Catch: all -> 0x03ec, TryCatch #0 {all -> 0x03ec, blocks: (B:3:0x0009, B:5:0x0012, B:8:0x001d, B:12:0x0027, B:15:0x0036, B:118:0x01ab, B:120:0x01bb, B:121:0x01be, B:123:0x01cd, B:126:0x01de, B:130:0x01e9, B:133:0x01ef, B:134:0x01f6, B:157:0x0242, B:135:0x01fa, B:137:0x0201, B:139:0x0205, B:141:0x020f, B:143:0x0216, B:147:0x021e, B:150:0x0229, B:153:0x0233, B:154:0x023a, B:158:0x0247, B:159:0x024c, B:161:0x0252, B:163:0x0258, B:166:0x0263, B:168:0x026e, B:175:0x0285, B:176:0x0287, B:177:0x0297, B:179:0x029b, B:181:0x02a1, B:211:0x0312, B:185:0x02af, B:187:0x02ba, B:189:0x02c0, B:191:0x02cb, B:193:0x02d2, B:195:0x02d6, B:196:0x02d9, B:198:0x02df, B:199:0x02e6, B:201:0x02ee, B:203:0x02f4, B:204:0x02fb, B:205:0x02fd, B:207:0x0303, B:208:0x030a, B:212:0x031e, B:216:0x032e, B:217:0x033e, B:219:0x0342, B:221:0x0348, B:251:0x03b9, B:225:0x0356, B:227:0x0361, B:229:0x0367, B:231:0x0372, B:233:0x0379, B:235:0x037d, B:236:0x0380, B:238:0x0386, B:239:0x038d, B:241:0x0395, B:243:0x039b, B:244:0x03a2, B:245:0x03a4, B:247:0x03aa, B:248:0x03b1, B:253:0x03c7, B:255:0x03d1, B:260:0x03e4, B:261:0x03e6, B:18:0x0041, B:20:0x0051, B:21:0x0054, B:23:0x005e, B:26:0x006f, B:30:0x007a, B:64:0x00e8, B:66:0x00ec, B:33:0x0080, B:35:0x0087, B:37:0x008b, B:39:0x0095, B:41:0x009c, B:45:0x00a4, B:48:0x00af, B:51:0x00b9, B:52:0x00c0, B:55:0x00c8, B:56:0x00cd, B:57:0x00d2, B:59:0x00d8, B:61:0x00de, B:67:0x00f2, B:69:0x0104, B:70:0x0107, B:72:0x0115, B:75:0x0126, B:79:0x0131, B:113:0x019f, B:115:0x01a3, B:82:0x0137, B:84:0x013e, B:86:0x0142, B:88:0x014c, B:90:0x0153, B:94:0x015b, B:97:0x0166, B:100:0x0170, B:101:0x0177, B:104:0x017f, B:105:0x0184, B:106:0x0189, B:108:0x018f, B:110:0x0195), top: B:267:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:116:0x01a8  */
    /* JADX WARN: Code duplicated, block: B:348:0x019e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:349:0x0135 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:357:0x0184 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:67:0x00f2 A[Catch: all -> 0x03ec, TryCatch #0 {all -> 0x03ec, blocks: (B:3:0x0009, B:5:0x0012, B:8:0x001d, B:12:0x0027, B:15:0x0036, B:118:0x01ab, B:120:0x01bb, B:121:0x01be, B:123:0x01cd, B:126:0x01de, B:130:0x01e9, B:133:0x01ef, B:134:0x01f6, B:157:0x0242, B:135:0x01fa, B:137:0x0201, B:139:0x0205, B:141:0x020f, B:143:0x0216, B:147:0x021e, B:150:0x0229, B:153:0x0233, B:154:0x023a, B:158:0x0247, B:159:0x024c, B:161:0x0252, B:163:0x0258, B:166:0x0263, B:168:0x026e, B:175:0x0285, B:176:0x0287, B:177:0x0297, B:179:0x029b, B:181:0x02a1, B:211:0x0312, B:185:0x02af, B:187:0x02ba, B:189:0x02c0, B:191:0x02cb, B:193:0x02d2, B:195:0x02d6, B:196:0x02d9, B:198:0x02df, B:199:0x02e6, B:201:0x02ee, B:203:0x02f4, B:204:0x02fb, B:205:0x02fd, B:207:0x0303, B:208:0x030a, B:212:0x031e, B:216:0x032e, B:217:0x033e, B:219:0x0342, B:221:0x0348, B:251:0x03b9, B:225:0x0356, B:227:0x0361, B:229:0x0367, B:231:0x0372, B:233:0x0379, B:235:0x037d, B:236:0x0380, B:238:0x0386, B:239:0x038d, B:241:0x0395, B:243:0x039b, B:244:0x03a2, B:245:0x03a4, B:247:0x03aa, B:248:0x03b1, B:253:0x03c7, B:255:0x03d1, B:260:0x03e4, B:261:0x03e6, B:18:0x0041, B:20:0x0051, B:21:0x0054, B:23:0x005e, B:26:0x006f, B:30:0x007a, B:64:0x00e8, B:66:0x00ec, B:33:0x0080, B:35:0x0087, B:37:0x008b, B:39:0x0095, B:41:0x009c, B:45:0x00a4, B:48:0x00af, B:51:0x00b9, B:52:0x00c0, B:55:0x00c8, B:56:0x00cd, B:57:0x00d2, B:59:0x00d8, B:61:0x00de, B:67:0x00f2, B:69:0x0104, B:70:0x0107, B:72:0x0115, B:75:0x0126, B:79:0x0131, B:113:0x019f, B:115:0x01a3, B:82:0x0137, B:84:0x013e, B:86:0x0142, B:88:0x014c, B:90:0x0153, B:94:0x015b, B:97:0x0166, B:100:0x0170, B:101:0x0177, B:104:0x017f, B:105:0x0184, B:106:0x0189, B:108:0x018f, B:110:0x0195), top: B:267:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:69:0x0104 A[Catch: all -> 0x03ec, TryCatch #0 {all -> 0x03ec, blocks: (B:3:0x0009, B:5:0x0012, B:8:0x001d, B:12:0x0027, B:15:0x0036, B:118:0x01ab, B:120:0x01bb, B:121:0x01be, B:123:0x01cd, B:126:0x01de, B:130:0x01e9, B:133:0x01ef, B:134:0x01f6, B:157:0x0242, B:135:0x01fa, B:137:0x0201, B:139:0x0205, B:141:0x020f, B:143:0x0216, B:147:0x021e, B:150:0x0229, B:153:0x0233, B:154:0x023a, B:158:0x0247, B:159:0x024c, B:161:0x0252, B:163:0x0258, B:166:0x0263, B:168:0x026e, B:175:0x0285, B:176:0x0287, B:177:0x0297, B:179:0x029b, B:181:0x02a1, B:211:0x0312, B:185:0x02af, B:187:0x02ba, B:189:0x02c0, B:191:0x02cb, B:193:0x02d2, B:195:0x02d6, B:196:0x02d9, B:198:0x02df, B:199:0x02e6, B:201:0x02ee, B:203:0x02f4, B:204:0x02fb, B:205:0x02fd, B:207:0x0303, B:208:0x030a, B:212:0x031e, B:216:0x032e, B:217:0x033e, B:219:0x0342, B:221:0x0348, B:251:0x03b9, B:225:0x0356, B:227:0x0361, B:229:0x0367, B:231:0x0372, B:233:0x0379, B:235:0x037d, B:236:0x0380, B:238:0x0386, B:239:0x038d, B:241:0x0395, B:243:0x039b, B:244:0x03a2, B:245:0x03a4, B:247:0x03aa, B:248:0x03b1, B:253:0x03c7, B:255:0x03d1, B:260:0x03e4, B:261:0x03e6, B:18:0x0041, B:20:0x0051, B:21:0x0054, B:23:0x005e, B:26:0x006f, B:30:0x007a, B:64:0x00e8, B:66:0x00ec, B:33:0x0080, B:35:0x0087, B:37:0x008b, B:39:0x0095, B:41:0x009c, B:45:0x00a4, B:48:0x00af, B:51:0x00b9, B:52:0x00c0, B:55:0x00c8, B:56:0x00cd, B:57:0x00d2, B:59:0x00d8, B:61:0x00de, B:67:0x00f2, B:69:0x0104, B:70:0x0107, B:72:0x0115, B:75:0x0126, B:79:0x0131, B:113:0x019f, B:115:0x01a3, B:82:0x0137, B:84:0x013e, B:86:0x0142, B:88:0x014c, B:90:0x0153, B:94:0x015b, B:97:0x0166, B:100:0x0170, B:101:0x0177, B:104:0x017f, B:105:0x0184, B:106:0x0189, B:108:0x018f, B:110:0x0195), top: B:267:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:72:0x0115 A[Catch: all -> 0x03ec, TryCatch #0 {all -> 0x03ec, blocks: (B:3:0x0009, B:5:0x0012, B:8:0x001d, B:12:0x0027, B:15:0x0036, B:118:0x01ab, B:120:0x01bb, B:121:0x01be, B:123:0x01cd, B:126:0x01de, B:130:0x01e9, B:133:0x01ef, B:134:0x01f6, B:157:0x0242, B:135:0x01fa, B:137:0x0201, B:139:0x0205, B:141:0x020f, B:143:0x0216, B:147:0x021e, B:150:0x0229, B:153:0x0233, B:154:0x023a, B:158:0x0247, B:159:0x024c, B:161:0x0252, B:163:0x0258, B:166:0x0263, B:168:0x026e, B:175:0x0285, B:176:0x0287, B:177:0x0297, B:179:0x029b, B:181:0x02a1, B:211:0x0312, B:185:0x02af, B:187:0x02ba, B:189:0x02c0, B:191:0x02cb, B:193:0x02d2, B:195:0x02d6, B:196:0x02d9, B:198:0x02df, B:199:0x02e6, B:201:0x02ee, B:203:0x02f4, B:204:0x02fb, B:205:0x02fd, B:207:0x0303, B:208:0x030a, B:212:0x031e, B:216:0x032e, B:217:0x033e, B:219:0x0342, B:221:0x0348, B:251:0x03b9, B:225:0x0356, B:227:0x0361, B:229:0x0367, B:231:0x0372, B:233:0x0379, B:235:0x037d, B:236:0x0380, B:238:0x0386, B:239:0x038d, B:241:0x0395, B:243:0x039b, B:244:0x03a2, B:245:0x03a4, B:247:0x03aa, B:248:0x03b1, B:253:0x03c7, B:255:0x03d1, B:260:0x03e4, B:261:0x03e6, B:18:0x0041, B:20:0x0051, B:21:0x0054, B:23:0x005e, B:26:0x006f, B:30:0x007a, B:64:0x00e8, B:66:0x00ec, B:33:0x0080, B:35:0x0087, B:37:0x008b, B:39:0x0095, B:41:0x009c, B:45:0x00a4, B:48:0x00af, B:51:0x00b9, B:52:0x00c0, B:55:0x00c8, B:56:0x00cd, B:57:0x00d2, B:59:0x00d8, B:61:0x00de, B:67:0x00f2, B:69:0x0104, B:70:0x0107, B:72:0x0115, B:75:0x0126, B:79:0x0131, B:113:0x019f, B:115:0x01a3, B:82:0x0137, B:84:0x013e, B:86:0x0142, B:88:0x014c, B:90:0x0153, B:94:0x015b, B:97:0x0166, B:100:0x0170, B:101:0x0177, B:104:0x017f, B:105:0x0184, B:106:0x0189, B:108:0x018f, B:110:0x0195), top: B:267:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:74:0x0124 A[ADDED_TO_REGION, LOOP:15: B:74:0x0124->B:105:0x0184, LOOP_START, PHI: r10
  0x0124: PHI (r10v9 androidx.compose.ui.Modifier$Node) = (r10v4 androidx.compose.ui.Modifier$Node), (r10v10 androidx.compose.ui.Modifier$Node) binds: [B:73:0x0122, B:105:0x0184] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:75:0x0126 A[Catch: all -> 0x03ec, TryCatch #0 {all -> 0x03ec, blocks: (B:3:0x0009, B:5:0x0012, B:8:0x001d, B:12:0x0027, B:15:0x0036, B:118:0x01ab, B:120:0x01bb, B:121:0x01be, B:123:0x01cd, B:126:0x01de, B:130:0x01e9, B:133:0x01ef, B:134:0x01f6, B:157:0x0242, B:135:0x01fa, B:137:0x0201, B:139:0x0205, B:141:0x020f, B:143:0x0216, B:147:0x021e, B:150:0x0229, B:153:0x0233, B:154:0x023a, B:158:0x0247, B:159:0x024c, B:161:0x0252, B:163:0x0258, B:166:0x0263, B:168:0x026e, B:175:0x0285, B:176:0x0287, B:177:0x0297, B:179:0x029b, B:181:0x02a1, B:211:0x0312, B:185:0x02af, B:187:0x02ba, B:189:0x02c0, B:191:0x02cb, B:193:0x02d2, B:195:0x02d6, B:196:0x02d9, B:198:0x02df, B:199:0x02e6, B:201:0x02ee, B:203:0x02f4, B:204:0x02fb, B:205:0x02fd, B:207:0x0303, B:208:0x030a, B:212:0x031e, B:216:0x032e, B:217:0x033e, B:219:0x0342, B:221:0x0348, B:251:0x03b9, B:225:0x0356, B:227:0x0361, B:229:0x0367, B:231:0x0372, B:233:0x0379, B:235:0x037d, B:236:0x0380, B:238:0x0386, B:239:0x038d, B:241:0x0395, B:243:0x039b, B:244:0x03a2, B:245:0x03a4, B:247:0x03aa, B:248:0x03b1, B:253:0x03c7, B:255:0x03d1, B:260:0x03e4, B:261:0x03e6, B:18:0x0041, B:20:0x0051, B:21:0x0054, B:23:0x005e, B:26:0x006f, B:30:0x007a, B:64:0x00e8, B:66:0x00ec, B:33:0x0080, B:35:0x0087, B:37:0x008b, B:39:0x0095, B:41:0x009c, B:45:0x00a4, B:48:0x00af, B:51:0x00b9, B:52:0x00c0, B:55:0x00c8, B:56:0x00cd, B:57:0x00d2, B:59:0x00d8, B:61:0x00de, B:67:0x00f2, B:69:0x0104, B:70:0x0107, B:72:0x0115, B:75:0x0126, B:79:0x0131, B:113:0x019f, B:115:0x01a3, B:82:0x0137, B:84:0x013e, B:86:0x0142, B:88:0x014c, B:90:0x0153, B:94:0x015b, B:97:0x0166, B:100:0x0170, B:101:0x0177, B:104:0x017f, B:105:0x0184, B:106:0x0189, B:108:0x018f, B:110:0x0195), top: B:267:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:77:0x012d  */
    /* JADX WARN: Code duplicated, block: B:79:0x0131 A[Catch: all -> 0x03ec, TryCatch #0 {all -> 0x03ec, blocks: (B:3:0x0009, B:5:0x0012, B:8:0x001d, B:12:0x0027, B:15:0x0036, B:118:0x01ab, B:120:0x01bb, B:121:0x01be, B:123:0x01cd, B:126:0x01de, B:130:0x01e9, B:133:0x01ef, B:134:0x01f6, B:157:0x0242, B:135:0x01fa, B:137:0x0201, B:139:0x0205, B:141:0x020f, B:143:0x0216, B:147:0x021e, B:150:0x0229, B:153:0x0233, B:154:0x023a, B:158:0x0247, B:159:0x024c, B:161:0x0252, B:163:0x0258, B:166:0x0263, B:168:0x026e, B:175:0x0285, B:176:0x0287, B:177:0x0297, B:179:0x029b, B:181:0x02a1, B:211:0x0312, B:185:0x02af, B:187:0x02ba, B:189:0x02c0, B:191:0x02cb, B:193:0x02d2, B:195:0x02d6, B:196:0x02d9, B:198:0x02df, B:199:0x02e6, B:201:0x02ee, B:203:0x02f4, B:204:0x02fb, B:205:0x02fd, B:207:0x0303, B:208:0x030a, B:212:0x031e, B:216:0x032e, B:217:0x033e, B:219:0x0342, B:221:0x0348, B:251:0x03b9, B:225:0x0356, B:227:0x0361, B:229:0x0367, B:231:0x0372, B:233:0x0379, B:235:0x037d, B:236:0x0380, B:238:0x0386, B:239:0x038d, B:241:0x0395, B:243:0x039b, B:244:0x03a2, B:245:0x03a4, B:247:0x03aa, B:248:0x03b1, B:253:0x03c7, B:255:0x03d1, B:260:0x03e4, B:261:0x03e6, B:18:0x0041, B:20:0x0051, B:21:0x0054, B:23:0x005e, B:26:0x006f, B:30:0x007a, B:64:0x00e8, B:66:0x00ec, B:33:0x0080, B:35:0x0087, B:37:0x008b, B:39:0x0095, B:41:0x009c, B:45:0x00a4, B:48:0x00af, B:51:0x00b9, B:52:0x00c0, B:55:0x00c8, B:56:0x00cd, B:57:0x00d2, B:59:0x00d8, B:61:0x00de, B:67:0x00f2, B:69:0x0104, B:70:0x0107, B:72:0x0115, B:75:0x0126, B:79:0x0131, B:113:0x019f, B:115:0x01a3, B:82:0x0137, B:84:0x013e, B:86:0x0142, B:88:0x014c, B:90:0x0153, B:94:0x015b, B:97:0x0166, B:100:0x0170, B:101:0x0177, B:104:0x017f, B:105:0x0184, B:106:0x0189, B:108:0x018f, B:110:0x0195), top: B:267:0x0009 }] */
    /* JADX WARN: Code duplicated, block: B:82:0x0137 A[Catch: all -> 0x03ec, TryCatch #0 {all -> 0x03ec, blocks: (B:3:0x0009, B:5:0x0012, B:8:0x001d, B:12:0x0027, B:15:0x0036, B:118:0x01ab, B:120:0x01bb, B:121:0x01be, B:123:0x01cd, B:126:0x01de, B:130:0x01e9, B:133:0x01ef, B:134:0x01f6, B:157:0x0242, B:135:0x01fa, B:137:0x0201, B:139:0x0205, B:141:0x020f, B:143:0x0216, B:147:0x021e, B:150:0x0229, B:153:0x0233, B:154:0x023a, B:158:0x0247, B:159:0x024c, B:161:0x0252, B:163:0x0258, B:166:0x0263, B:168:0x026e, B:175:0x0285, B:176:0x0287, B:177:0x0297, B:179:0x029b, B:181:0x02a1, B:211:0x0312, B:185:0x02af, B:187:0x02ba, B:189:0x02c0, B:191:0x02cb, B:193:0x02d2, B:195:0x02d6, B:196:0x02d9, B:198:0x02df, B:199:0x02e6, B:201:0x02ee, B:203:0x02f4, B:204:0x02fb, B:205:0x02fd, B:207:0x0303, B:208:0x030a, B:212:0x031e, B:216:0x032e, B:217:0x033e, B:219:0x0342, B:221:0x0348, B:251:0x03b9, B:225:0x0356, B:227:0x0361, B:229:0x0367, B:231:0x0372, B:233:0x0379, B:235:0x037d, B:236:0x0380, B:238:0x0386, B:239:0x038d, B:241:0x0395, B:243:0x039b, B:244:0x03a2, B:245:0x03a4, B:247:0x03aa, B:248:0x03b1, B:253:0x03c7, B:255:0x03d1, B:260:0x03e4, B:261:0x03e6, B:18:0x0041, B:20:0x0051, B:21:0x0054, B:23:0x005e, B:26:0x006f, B:30:0x007a, B:64:0x00e8, B:66:0x00ec, B:33:0x0080, B:35:0x0087, B:37:0x008b, B:39:0x0095, B:41:0x009c, B:45:0x00a4, B:48:0x00af, B:51:0x00b9, B:52:0x00c0, B:55:0x00c8, B:56:0x00cd, B:57:0x00d2, B:59:0x00d8, B:61:0x00de, B:67:0x00f2, B:69:0x0104, B:70:0x0107, B:72:0x0115, B:75:0x0126, B:79:0x0131, B:113:0x019f, B:115:0x01a3, B:82:0x0137, B:84:0x013e, B:86:0x0142, B:88:0x014c, B:90:0x0153, B:94:0x015b, B:97:0x0166, B:100:0x0170, B:101:0x0177, B:104:0x017f, B:105:0x0184, B:106:0x0189, B:108:0x018f, B:110:0x0195), top: B:267:0x0009 }] */
    @Override // androidx.compose.ui.focus.FocusOwner
    /* JADX INFO: renamed from: dispatchKeyEvent-YhN2O0w */
    public boolean mo4341dispatchKeyEventYhN2O0w(KeyEvent keyEvent, Function0<Boolean> onFocusedItem) {
        FocusTargetNode focusTargetNode;
        int iM6550constructorimpl;
        Modifier.Node parent;
        LayoutNode layoutNodeRequireLayoutNode;
        Object obj;
        KeyInputModifierNode keyInputModifierNode;
        Modifier.Node node;
        NodeChain nodes;
        MutableVector mutableVector;
        Modifier.Node nodePop;
        Object obj2;
        NodeChain nodes2;
        NodeChain nodes3;
        Trace.beginSection("FocusOwnerImpl:dispatchKeyEvent");
        try {
            if (this.focusInvalidationManager.hasPendingInvalidation()) {
                System.out.println((Object) "FocusRelatedWarning: Dispatching key event while focus system is invalidated.");
                Trace.endSection();
                return false;
            }
            if (!m4350validateKeyEventZmokQxo(keyEvent)) {
                Trace.endSection();
                return false;
            }
            FocusTargetNode focusTargetNodeFindFocusTargetNode = findFocusTargetNode();
            if (focusTargetNodeFindFocusTargetNode == null || (node = lastLocalKeyInputNode(focusTargetNodeFindFocusTargetNode)) == null) {
                if (focusTargetNodeFindFocusTargetNode != null) {
                    FocusTargetNode focusTargetNode2 = focusTargetNodeFindFocusTargetNode;
                    int iM6550constructorimpl2 = NodeKind.m6550constructorimpl(Fields.Shape);
                    if (!focusTargetNode2.getNode().getIsAttached()) {
                        InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
                    }
                    Modifier.Node node2 = focusTargetNode2.getNode();
                    LayoutNode layoutNodeRequireLayoutNode2 = DelegatableNodeKt.requireLayoutNode(focusTargetNode2);
                    loop10: while (true) {
                        if (layoutNodeRequireLayoutNode2 == null) {
                            obj2 = null;
                            break;
                        }
                        if ((layoutNodeRequireLayoutNode2.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl2) != 0) {
                            while (node2 != null) {
                                if ((node2.getKindSet() & iM6550constructorimpl2) != 0) {
                                    MutableVector mutableVector2 = null;
                                    Modifier.Node nodePop2 = node2;
                                    while (nodePop2 != null) {
                                        if (nodePop2 instanceof KeyInputModifierNode) {
                                            obj2 = nodePop2;
                                            break loop10;
                                        }
                                        if ((nodePop2.getKindSet() & iM6550constructorimpl2) != 0 && (nodePop2 instanceof DelegatingNode)) {
                                            Modifier.Node delegate = ((DelegatingNode) nodePop2).getDelegate();
                                            int i = 0;
                                            nodePop2 = nodePop2;
                                            while (delegate != null) {
                                                if ((delegate.getKindSet() & iM6550constructorimpl2) != 0) {
                                                    i++;
                                                    if (i == 1) {
                                                        nodePop2 = delegate;
                                                    } else {
                                                        if (mutableVector2 == null) {
                                                            mutableVector2 = new MutableVector(new Modifier.Node[16], 0);
                                                        }
                                                        if (nodePop2 != null) {
                                                            if (mutableVector2 != null) {
                                                                Boolean.valueOf(mutableVector2.add(nodePop2));
                                                            }
                                                            nodePop2 = null;
                                                        }
                                                        if (mutableVector2 != null) {
                                                            Boolean.valueOf(mutableVector2.add(delegate));
                                                        }
                                                    }
                                                }
                                                delegate = delegate.getChild();
                                                nodePop2 = nodePop2;
                                            }
                                            if (i == 1) {
                                            }
                                        }
                                        nodePop2 = DelegatableNodeKt.pop(mutableVector2);
                                    }
                                }
                                node2 = node2.getParent();
                            }
                        }
                        layoutNodeRequireLayoutNode2 = layoutNodeRequireLayoutNode2.getParent$ui_release();
                        node2 = (layoutNodeRequireLayoutNode2 == null || (nodes2 = layoutNodeRequireLayoutNode2.getNodes()) == null) ? null : nodes2.getTail();
                    }
                    KeyInputModifierNode keyInputModifierNode2 = (KeyInputModifierNode) obj2;
                    if (keyInputModifierNode2 != null) {
                        node = keyInputModifierNode2.getNode();
                    } else {
                        focusTargetNode = this.rootFocusNode;
                        iM6550constructorimpl = NodeKind.m6550constructorimpl(Fields.Shape);
                        if (!focusTargetNode.getNode().getIsAttached()) {
                            InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
                        }
                        parent = focusTargetNode.getNode().getParent();
                        layoutNodeRequireLayoutNode = DelegatableNodeKt.requireLayoutNode(focusTargetNode);
                        loop14: while (true) {
                            if (layoutNodeRequireLayoutNode != null) {
                                obj = null;
                                break;
                            }
                            if ((layoutNodeRequireLayoutNode.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl) != 0) {
                                while (parent != null) {
                                    if ((parent.getKindSet() & iM6550constructorimpl) != 0) {
                                        mutableVector = null;
                                        nodePop = parent;
                                        while (nodePop != null) {
                                            if (nodePop instanceof KeyInputModifierNode) {
                                                obj = nodePop;
                                                break loop14;
                                            }
                                            if ((nodePop.getKindSet() & iM6550constructorimpl) == 0 && (nodePop instanceof DelegatingNode)) {
                                                Modifier.Node delegate2 = ((DelegatingNode) nodePop).getDelegate();
                                                int i2 = 0;
                                                nodePop = nodePop;
                                                while (delegate2 != null) {
                                                    if ((delegate2.getKindSet() & iM6550constructorimpl) != 0) {
                                                        i2++;
                                                        if (i2 == 1) {
                                                            nodePop = delegate2;
                                                        } else {
                                                            if (mutableVector == null) {
                                                                mutableVector = new MutableVector(new Modifier.Node[16], 0);
                                                            }
                                                            if (nodePop != null) {
                                                                if (mutableVector != null) {
                                                                    Boolean.valueOf(mutableVector.add(nodePop));
                                                                }
                                                                nodePop = null;
                                                            }
                                                            if (mutableVector != null) {
                                                                Boolean.valueOf(mutableVector.add(delegate2));
                                                            }
                                                        }
                                                    }
                                                    delegate2 = delegate2.getChild();
                                                    nodePop = nodePop;
                                                }
                                                if (i2 == 1) {
                                                }
                                            }
                                            nodePop = DelegatableNodeKt.pop(mutableVector);
                                        }
                                    }
                                    parent = parent.getParent();
                                }
                            }
                            layoutNodeRequireLayoutNode = layoutNodeRequireLayoutNode.getParent$ui_release();
                            parent = (layoutNodeRequireLayoutNode != null || (nodes = layoutNodeRequireLayoutNode.getNodes()) == null) ? null : nodes.getTail();
                        }
                        keyInputModifierNode = (KeyInputModifierNode) obj;
                        if (keyInputModifierNode != null) {
                            node = keyInputModifierNode.getNode();
                        } else {
                            node = null;
                        }
                    }
                } else {
                    focusTargetNode = this.rootFocusNode;
                    iM6550constructorimpl = NodeKind.m6550constructorimpl(Fields.Shape);
                    if (!focusTargetNode.getNode().getIsAttached()) {
                        InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
                    }
                    parent = focusTargetNode.getNode().getParent();
                    layoutNodeRequireLayoutNode = DelegatableNodeKt.requireLayoutNode(focusTargetNode);
                    loop14: while (true) {
                        if (layoutNodeRequireLayoutNode != null) {
                            obj = null;
                            break;
                        }
                        if ((layoutNodeRequireLayoutNode.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl) != 0) {
                            while (parent != null) {
                                if ((parent.getKindSet() & iM6550constructorimpl) != 0) {
                                    mutableVector = null;
                                    nodePop = parent;
                                    while (nodePop != null) {
                                        if (nodePop instanceof KeyInputModifierNode) {
                                            obj = nodePop;
                                            break loop14;
                                        }
                                        if ((nodePop.getKindSet() & iM6550constructorimpl) == 0) {
                                        }
                                        nodePop = DelegatableNodeKt.pop(mutableVector);
                                    }
                                }
                                parent = parent.getParent();
                            }
                        }
                        layoutNodeRequireLayoutNode = layoutNodeRequireLayoutNode.getParent$ui_release();
                        if (layoutNodeRequireLayoutNode != null) {
                        }
                    }
                    keyInputModifierNode = (KeyInputModifierNode) obj;
                    if (keyInputModifierNode != null) {
                        node = keyInputModifierNode.getNode();
                    } else {
                        node = null;
                    }
                }
            }
            if (node != null) {
                Modifier.Node node3 = node;
                int iM6550constructorimpl3 = NodeKind.m6550constructorimpl(Fields.Shape);
                if (!node3.getNode().getIsAttached()) {
                    InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
                }
                Modifier.Node parent2 = node3.getNode().getParent();
                LayoutNode layoutNodeRequireLayoutNode3 = DelegatableNodeKt.requireLayoutNode(node3);
                ArrayList arrayList = null;
                while (layoutNodeRequireLayoutNode3 != null) {
                    if ((layoutNodeRequireLayoutNode3.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl3) != 0) {
                        while (parent2 != null) {
                            if ((parent2.getKindSet() & iM6550constructorimpl3) != 0) {
                                Modifier.Node nodePop3 = parent2;
                                MutableVector mutableVector3 = null;
                                while (nodePop3 != null) {
                                    if (nodePop3 instanceof KeyInputModifierNode) {
                                        if (arrayList == null) {
                                            arrayList = new ArrayList();
                                        }
                                        arrayList.add(nodePop3);
                                    } else if ((nodePop3.getKindSet() & iM6550constructorimpl3) != 0 && (nodePop3 instanceof DelegatingNode)) {
                                        int i3 = 0;
                                        for (Modifier.Node delegate3 = ((DelegatingNode) nodePop3).getDelegate(); delegate3 != null; delegate3 = delegate3.getChild()) {
                                            if ((delegate3.getKindSet() & iM6550constructorimpl3) != 0) {
                                                i3++;
                                                if (i3 == 1) {
                                                    nodePop3 = delegate3;
                                                } else {
                                                    if (mutableVector3 == null) {
                                                        mutableVector3 = new MutableVector(new Modifier.Node[16], 0);
                                                    }
                                                    if (nodePop3 != null) {
                                                        if (mutableVector3 != null) {
                                                            Boolean.valueOf(mutableVector3.add(nodePop3));
                                                        }
                                                        nodePop3 = null;
                                                    }
                                                    if (mutableVector3 != null) {
                                                        Boolean.valueOf(mutableVector3.add(delegate3));
                                                    }
                                                }
                                            }
                                        }
                                        if (i3 == 1) {
                                        }
                                    }
                                    nodePop3 = DelegatableNodeKt.pop(mutableVector3);
                                }
                            }
                            parent2 = parent2.getParent();
                        }
                    }
                    layoutNodeRequireLayoutNode3 = layoutNodeRequireLayoutNode3.getParent$ui_release();
                    parent2 = (layoutNodeRequireLayoutNode3 == null || (nodes3 = layoutNodeRequireLayoutNode3.getNodes()) == null) ? null : nodes3.getTail();
                }
                if (arrayList != null) {
                    int size = arrayList.size() - 1;
                    if (size >= 0) {
                        while (true) {
                            int i4 = size - 1;
                            if (((KeyInputModifierNode) arrayList.get(size)).mo304onPreKeyEventZmokQxo(keyEvent)) {
                                Trace.endSection();
                                return true;
                            }
                            if (i4 < 0) {
                                break;
                            }
                            size = i4;
                        }
                    }
                    Unit unit = Unit.INSTANCE;
                }
                Modifier.Node node4 = node3.getNode();
                Ref.ObjectRef objectRef = new Ref.ObjectRef();
                Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
                objectRef2.element = node4;
                while (objectRef2.element != null) {
                    if (objectRef2.element instanceof KeyInputModifierNode) {
                        if (((KeyInputModifierNode) objectRef2.element).mo304onPreKeyEventZmokQxo(keyEvent)) {
                            Trace.endSection();
                            return true;
                        }
                    } else if ((((Modifier.Node) objectRef2.element).getKindSet() & iM6550constructorimpl3) != 0 && (objectRef2.element instanceof DelegatingNode)) {
                        int i5 = 0;
                        for (Modifier.Node delegate4 = ((DelegatingNode) objectRef2.element).getDelegate(); delegate4 != null; delegate4 = delegate4.getChild()) {
                            if ((delegate4.getKindSet() & iM6550constructorimpl3) != 0) {
                                i5++;
                                if (i5 == 1) {
                                    objectRef2.element = delegate4;
                                } else {
                                    MutableVector mutableVector4 = (MutableVector) objectRef.element;
                                    if (mutableVector4 == null) {
                                        mutableVector4 = new MutableVector(new Modifier.Node[16], 0);
                                    }
                                    objectRef.element = mutableVector4;
                                    Modifier.Node node5 = (Modifier.Node) objectRef2.element;
                                    if (node5 != null) {
                                        MutableVector mutableVector5 = (MutableVector) objectRef.element;
                                        if (mutableVector5 != null) {
                                            Boolean.valueOf(mutableVector5.add(node5));
                                        }
                                        objectRef2.element = null;
                                    }
                                    MutableVector mutableVector6 = (MutableVector) objectRef.element;
                                    if (mutableVector6 != null) {
                                        Boolean.valueOf(mutableVector6.add(delegate4));
                                    }
                                }
                            }
                        }
                        if (i5 == 1) {
                        }
                    }
                    objectRef2.element = DelegatableNodeKt.pop((MutableVector) objectRef.element);
                }
                if (((Boolean) onFocusedItem.invoke()).booleanValue()) {
                    Trace.endSection();
                    return true;
                }
                Modifier.Node node6 = node3.getNode();
                Ref.ObjectRef objectRef3 = new Ref.ObjectRef();
                Ref.ObjectRef objectRef4 = new Ref.ObjectRef();
                objectRef4.element = node6;
                while (objectRef4.element != null) {
                    if (objectRef4.element instanceof KeyInputModifierNode) {
                        if (((KeyInputModifierNode) objectRef4.element).mo302onKeyEventZmokQxo(keyEvent)) {
                            Trace.endSection();
                            return true;
                        }
                    } else if ((((Modifier.Node) objectRef4.element).getKindSet() & iM6550constructorimpl3) != 0 && (objectRef4.element instanceof DelegatingNode)) {
                        int i6 = 0;
                        for (Modifier.Node delegate5 = ((DelegatingNode) objectRef4.element).getDelegate(); delegate5 != null; delegate5 = delegate5.getChild()) {
                            if ((delegate5.getKindSet() & iM6550constructorimpl3) != 0) {
                                i6++;
                                if (i6 == 1) {
                                    objectRef4.element = delegate5;
                                } else {
                                    MutableVector mutableVector7 = (MutableVector) objectRef3.element;
                                    if (mutableVector7 == null) {
                                        mutableVector7 = new MutableVector(new Modifier.Node[16], 0);
                                    }
                                    objectRef3.element = mutableVector7;
                                    Modifier.Node node7 = (Modifier.Node) objectRef4.element;
                                    if (node7 != null) {
                                        MutableVector mutableVector8 = (MutableVector) objectRef3.element;
                                        if (mutableVector8 != null) {
                                            Boolean.valueOf(mutableVector8.add(node7));
                                        }
                                        objectRef4.element = null;
                                    }
                                    MutableVector mutableVector9 = (MutableVector) objectRef3.element;
                                    if (mutableVector9 != null) {
                                        Boolean.valueOf(mutableVector9.add(delegate5));
                                    }
                                }
                            }
                        }
                        if (i6 == 1) {
                        }
                    }
                    objectRef4.element = DelegatableNodeKt.pop((MutableVector) objectRef3.element);
                }
                if (arrayList != null) {
                    int size2 = arrayList.size();
                    for (int i7 = 0; i7 < size2; i7++) {
                        if (((KeyInputModifierNode) arrayList.get(i7)).mo302onKeyEventZmokQxo(keyEvent)) {
                            Trace.endSection();
                            return true;
                        }
                    }
                    Unit unit2 = Unit.INSTANCE;
                }
                Unit unit3 = Unit.INSTANCE;
            }
            Trace.endSection();
            return false;
        } catch (Throwable th) {
            Trace.endSection();
            throw th;
        }
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v13 */
    /* JADX WARN: Type inference failed for: r10v4 */
    /* JADX WARN: Type inference failed for: r11v16 */
    /* JADX WARN: Type inference failed for: r11v17, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r11v18 */
    /* JADX WARN: Type inference failed for: r11v19, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r11v20, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r11v21 */
    /* JADX WARN: Type inference failed for: r11v22 */
    /* JADX WARN: Type inference failed for: r11v23 */
    /* JADX WARN: Type inference failed for: r11v24 */
    /* JADX WARN: Type inference failed for: r11v25 */
    /* JADX WARN: Type inference failed for: r11v26 */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r11v8 */
    /* JADX WARN: Type inference failed for: r13v16 */
    /* JADX WARN: Type inference failed for: r4v10, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r4v16 */
    /* JADX WARN: Type inference failed for: r4v17, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r4v18, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r4v19 */
    /* JADX WARN: Type inference failed for: r4v20 */
    /* JADX WARN: Type inference failed for: r4v21 */
    /* JADX WARN: Type inference failed for: r4v22 */
    /* JADX WARN: Type inference failed for: r4v25 */
    /* JADX WARN: Type inference failed for: r4v26, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r4v27, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r4v28 */
    /* JADX WARN: Type inference failed for: r4v29 */
    /* JADX WARN: Type inference failed for: r4v30 */
    /* JADX WARN: Type inference failed for: r4v31 */
    /* JADX WARN: Type inference failed for: r4v4, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r4v47 */
    /* JADX WARN: Type inference failed for: r4v48 */
    /* JADX WARN: Type inference failed for: r4v49 */
    /* JADX WARN: Type inference failed for: r4v5, types: [androidx.compose.ui.Modifier$Node] */
    /* JADX WARN: Type inference failed for: r4v50 */
    /* JADX WARN: Type inference failed for: r4v9, types: [androidx.compose.ui.Modifier$Node] */
    @Override // androidx.compose.ui.focus.FocusOwner
    public boolean dispatchRotaryEvent(RotaryScrollEvent event, Function0<Boolean> onFocusedItem) throws KotlinNothingValueException {
        RotaryInputModifierNode rotaryInputModifierNode;
        int size;
        NodeChain nodes;
        ?? Pop;
        NodeChain nodes2;
        if (this.focusInvalidationManager.hasPendingInvalidation()) {
            System.out.println((Object) "FocusRelatedWarning: Dispatching rotary event while the focus system is invalidated.");
            return false;
        }
        FocusTargetNode focusTargetNodeFindFocusTargetNode = findFocusTargetNode();
        if (focusTargetNodeFindFocusTargetNode != null) {
            FocusTargetNode focusTargetNode = focusTargetNodeFindFocusTargetNode;
            int iM6550constructorimpl = NodeKind.m6550constructorimpl(Fields.Clip);
            if (!focusTargetNode.getNode().getIsAttached()) {
                InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
            }
            Modifier.Node node = focusTargetNode.getNode();
            LayoutNode layoutNodeRequireLayoutNode = DelegatableNodeKt.requireLayoutNode(focusTargetNode);
            loop0: while (true) {
                if (layoutNodeRequireLayoutNode == null) {
                    Pop = 0;
                    break;
                }
                if ((layoutNodeRequireLayoutNode.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl) != 0) {
                    while (node != null) {
                        if ((node.getKindSet() & iM6550constructorimpl) != 0) {
                            MutableVector mutableVector = null;
                            Pop = node;
                            while (Pop != 0) {
                                if (Pop instanceof RotaryInputModifierNode) {
                                    break loop0;
                                }
                                if ((Pop.getKindSet() & iM6550constructorimpl) != 0 && (Pop instanceof DelegatingNode)) {
                                    Modifier.Node delegate = ((DelegatingNode) Pop).getDelegate();
                                    int i = 0;
                                    Pop = Pop;
                                    while (delegate != null) {
                                        if ((delegate.getKindSet() & iM6550constructorimpl) != 0) {
                                            i++;
                                            if (i == 1) {
                                                Pop = delegate;
                                            } else {
                                                if (mutableVector == null) {
                                                    mutableVector = new MutableVector(new Modifier.Node[16], 0);
                                                }
                                                if (Pop != 0) {
                                                    if (mutableVector != null) {
                                                        mutableVector.add(Pop);
                                                    }
                                                    Pop = 0;
                                                }
                                                if (mutableVector != null) {
                                                    mutableVector.add(delegate);
                                                }
                                            }
                                        }
                                        delegate = delegate.getChild();
                                        Pop = Pop;
                                    }
                                    if (i == 1) {
                                    }
                                }
                                Pop = DelegatableNodeKt.pop(mutableVector);
                            }
                        }
                        node = node.getParent();
                    }
                }
                layoutNodeRequireLayoutNode = layoutNodeRequireLayoutNode.getParent$ui_release();
                node = (layoutNodeRequireLayoutNode == null || (nodes2 = layoutNodeRequireLayoutNode.getNodes()) == null) ? null : nodes2.getTail();
            }
            rotaryInputModifierNode = (RotaryInputModifierNode) Pop;
        } else {
            rotaryInputModifierNode = null;
        }
        if (rotaryInputModifierNode != null) {
            RotaryInputModifierNode rotaryInputModifierNode2 = rotaryInputModifierNode;
            int iM6550constructorimpl2 = NodeKind.m6550constructorimpl(Fields.Clip);
            if (!rotaryInputModifierNode2.getNode().getIsAttached()) {
                InlineClassHelperKt.throwIllegalStateException("visitAncestors called on an unattached node");
            }
            Modifier.Node parent = rotaryInputModifierNode2.getNode().getParent();
            LayoutNode layoutNodeRequireLayoutNode2 = DelegatableNodeKt.requireLayoutNode(rotaryInputModifierNode2);
            ArrayList arrayList = null;
            while (layoutNodeRequireLayoutNode2 != null) {
                if ((layoutNodeRequireLayoutNode2.getNodes().getHead().getAggregateChildKindSet() & iM6550constructorimpl2) != 0) {
                    while (parent != null) {
                        if ((parent.getKindSet() & iM6550constructorimpl2) != 0) {
                            Modifier.Node nodePop = parent;
                            MutableVector mutableVector2 = null;
                            while (nodePop != null) {
                                if (nodePop instanceof RotaryInputModifierNode) {
                                    if (arrayList == null) {
                                        arrayList = new ArrayList();
                                    }
                                    arrayList.add(nodePop);
                                } else if ((nodePop.getKindSet() & iM6550constructorimpl2) != 0 && (nodePop instanceof DelegatingNode)) {
                                    int i2 = 0;
                                    for (Modifier.Node delegate2 = ((DelegatingNode) nodePop).getDelegate(); delegate2 != null; delegate2 = delegate2.getChild()) {
                                        if ((delegate2.getKindSet() & iM6550constructorimpl2) != 0) {
                                            i2++;
                                            if (i2 == 1) {
                                                nodePop = delegate2;
                                            } else {
                                                if (mutableVector2 == null) {
                                                    mutableVector2 = new MutableVector(new Modifier.Node[16], 0);
                                                }
                                                if (nodePop != null) {
                                                    if (mutableVector2 != null) {
                                                        mutableVector2.add(nodePop);
                                                    }
                                                    nodePop = null;
                                                }
                                                if (mutableVector2 != null) {
                                                    mutableVector2.add(delegate2);
                                                }
                                            }
                                        }
                                    }
                                    if (i2 == 1) {
                                    }
                                }
                                nodePop = DelegatableNodeKt.pop(mutableVector2);
                            }
                        }
                        parent = parent.getParent();
                    }
                }
                layoutNodeRequireLayoutNode2 = layoutNodeRequireLayoutNode2.getParent$ui_release();
                parent = (layoutNodeRequireLayoutNode2 == null || (nodes = layoutNodeRequireLayoutNode2.getNodes()) == null) ? null : nodes.getTail();
            }
            if (arrayList != null && (size = arrayList.size() - 1) >= 0) {
                while (true) {
                    int i3 = size - 1;
                    if (((RotaryInputModifierNode) arrayList.get(size)).onPreRotaryScrollEvent(event)) {
                        return true;
                    }
                    if (i3 < 0) {
                        break;
                    }
                    size = i3;
                }
            }
            ?? node2 = rotaryInputModifierNode2.getNode();
            MutableVector mutableVector3 = null;
            while (node2 != 0) {
                if (node2 instanceof RotaryInputModifierNode) {
                    if (((RotaryInputModifierNode) node2).onPreRotaryScrollEvent(event)) {
                        return true;
                    }
                } else if ((node2.getKindSet() & iM6550constructorimpl2) != 0 && (node2 instanceof DelegatingNode)) {
                    Modifier.Node delegate3 = ((DelegatingNode) node2).getDelegate();
                    int i4 = 0;
                    node2 = node2;
                    while (delegate3 != null) {
                        if ((delegate3.getKindSet() & iM6550constructorimpl2) != 0) {
                            i4++;
                            if (i4 == 1) {
                                node2 = delegate3;
                            } else {
                                if (mutableVector3 == null) {
                                    mutableVector3 = new MutableVector(new Modifier.Node[16], 0);
                                }
                                if (node2 != 0) {
                                    if (mutableVector3 != null) {
                                        mutableVector3.add(node2);
                                    }
                                    node2 = 0;
                                }
                                if (mutableVector3 != null) {
                                    mutableVector3.add(delegate3);
                                }
                            }
                        }
                        delegate3 = delegate3.getChild();
                        node2 = node2;
                    }
                    if (i4 == 1) {
                    }
                }
                node2 = DelegatableNodeKt.pop(mutableVector3);
            }
            if (((Boolean) onFocusedItem.invoke()).booleanValue()) {
                return true;
            }
            ?? node3 = rotaryInputModifierNode2.getNode();
            MutableVector mutableVector4 = null;
            while (node3 != 0) {
                if (node3 instanceof RotaryInputModifierNode) {
                    if (((RotaryInputModifierNode) node3).onRotaryScrollEvent(event)) {
                        return true;
                    }
                } else if ((node3.getKindSet() & iM6550constructorimpl2) != 0 && (node3 instanceof DelegatingNode)) {
                    Modifier.Node delegate4 = ((DelegatingNode) node3).getDelegate();
                    int i5 = 0;
                    node3 = node3;
                    while (delegate4 != null) {
                        if ((delegate4.getKindSet() & iM6550constructorimpl2) != 0) {
                            i5++;
                            if (i5 == 1) {
                                node3 = delegate4;
                            } else {
                                if (mutableVector4 == null) {
                                    mutableVector4 = new MutableVector(new Modifier.Node[16], 0);
                                }
                                if (node3 != 0) {
                                    if (mutableVector4 != null) {
                                        mutableVector4.add(node3);
                                    }
                                    node3 = 0;
                                }
                                if (mutableVector4 != null) {
                                    mutableVector4.add(delegate4);
                                }
                            }
                        }
                        delegate4 = delegate4.getChild();
                        node3 = node3;
                    }
                    if (i5 == 1) {
                    }
                }
                node3 = DelegatableNodeKt.pop(mutableVector4);
            }
            if (arrayList != null) {
                int size2 = arrayList.size();
                for (int i6 = 0; i6 < size2; i6++) {
                    if (((RotaryInputModifierNode) arrayList.get(i6)).onRotaryScrollEvent(event)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    @Override // androidx.compose.ui.focus.FocusOwner
    /* JADX INFO: renamed from: focusSearch-ULY8qGw */
    public Boolean mo4342focusSearchULY8qGw(int focusDirection, Rect focusedRect, final Function1<? super FocusTargetNode, Boolean> onFound) throws NoWhenBranchMatchedException, KotlinNothingValueException {
        final FocusTargetNode focusTargetNodeFindFocusTargetNode = findFocusTargetNode();
        if (focusTargetNodeFindFocusTargetNode != null) {
            FocusRequester focusRequesterM4374customFocusSearchOMvw8 = FocusTraversalKt.m4374customFocusSearchOMvw8(focusTargetNodeFindFocusTargetNode, focusDirection, (LayoutDirection) this.onLayoutDirection.invoke());
            if (Intrinsics.areEqual(focusRequesterM4374customFocusSearchOMvw8, FocusRequester.INSTANCE.getCancel())) {
                return null;
            }
            if (Intrinsics.areEqual(focusRequesterM4374customFocusSearchOMvw8, FocusRequester.INSTANCE.getRedirect$ui_release())) {
                FocusTargetNode focusTargetNodeFindFocusTargetNode2 = findFocusTargetNode();
                if (focusTargetNodeFindFocusTargetNode2 != null) {
                    return (Boolean) onFound.invoke(focusTargetNodeFindFocusTargetNode2);
                }
                return null;
            }
            if (!Intrinsics.areEqual(focusRequesterM4374customFocusSearchOMvw8, FocusRequester.INSTANCE.getDefault())) {
                return Boolean.valueOf(focusRequesterM4374customFocusSearchOMvw8.findFocusTargetNode$ui_release(onFound));
            }
        } else {
            focusTargetNodeFindFocusTargetNode = null;
        }
        return FocusTraversalKt.m4375focusSearch0X8WOeE(this.rootFocusNode, focusDirection, (LayoutDirection) this.onLayoutDirection.invoke(), focusedRect, new Function1<FocusTargetNode, Boolean>() { // from class: androidx.compose.ui.focus.FocusOwnerImpl$focusSearch$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            {
                super(1);
            }

            public final Boolean invoke(FocusTargetNode focusTargetNode) {
                boolean zBooleanValue;
                if (Intrinsics.areEqual(focusTargetNode, focusTargetNodeFindFocusTargetNode)) {
                    zBooleanValue = false;
                } else {
                    if (Intrinsics.areEqual(focusTargetNode, this.getRootFocusNode())) {
                        throw new IllegalStateException("Focus search landed at the root.".toString());
                    }
                    zBooleanValue = ((Boolean) onFound.invoke(focusTargetNode)).booleanValue();
                }
                return Boolean.valueOf(zBooleanValue);
            }
        });
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public FocusTargetNode getActiveFocusTargetNode() {
        return this.activeFocusTargetNode;
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public Rect getFocusRect() {
        FocusTargetNode focusTargetNodeFindFocusTargetNode = findFocusTargetNode();
        if (focusTargetNodeFindFocusTargetNode != null) {
            return FocusTraversalKt.focusRect(focusTargetNodeFindFocusTargetNode);
        }
        return null;
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public FocusTransactionManager getFocusTransactionManager() {
        return this.focusTransactionManager;
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public MutableObjectList<FocusListener> getListeners() {
        return this.listeners;
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public Modifier getModifier() {
        return this.modifier;
    }

    /* JADX INFO: renamed from: getRootFocusNode$ui_release, reason: from getter */
    public final FocusTargetNode getRootFocusNode() {
        return this.rootFocusNode;
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public FocusState getRootState() {
        return this.rootFocusNode.getFocusState();
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    /* JADX INFO: renamed from: isFocusCaptured, reason: from getter */
    public boolean getIsFocusCaptured() {
        return this.isFocusCaptured;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    @Override // androidx.compose.ui.focus.FocusManager
    /* JADX INFO: renamed from: moveFocus-3ESFkO8 */
    public boolean mo4338moveFocus3ESFkO8(final int focusDirection) throws NoWhenBranchMatchedException, KotlinNothingValueException {
        if (ComposeUiFlags.isViewFocusFixEnabled && ((Boolean) this.onMoveFocusInterop.invoke(FocusDirection.m4320boximpl(focusDirection))).booleanValue()) {
            return true;
        }
        final Ref.ObjectRef objectRef = new Ref.ObjectRef();
        objectRef.element = false;
        int generation = getFocusTransactionManager().getGeneration();
        FocusTargetNode activeFocusTargetNode = getActiveFocusTargetNode();
        Boolean boolMo4342focusSearchULY8qGw = mo4342focusSearchULY8qGw(focusDirection, (Rect) this.onFocusRectInterop.invoke(), new Function1<FocusTargetNode, Boolean>() { // from class: androidx.compose.ui.focus.FocusOwnerImpl$moveFocus$focusSearchSuccess$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public final Boolean invoke(FocusTargetNode focusTargetNode) {
                objectRef.element = Boolean.valueOf(focusTargetNode.mo4359requestFocus3ESFkO8(focusDirection));
                Boolean bool = (Boolean) objectRef.element;
                return Boolean.valueOf(bool != null ? bool.booleanValue() : false);
            }
        });
        int generation2 = getFocusTransactionManager().getGeneration();
        if (Intrinsics.areEqual(boolMo4342focusSearchULY8qGw, true) && (generation != generation2 || (ComposeUiFlags.isTrackFocusEnabled && activeFocusTargetNode != getActiveFocusTargetNode()))) {
            return true;
        }
        if (boolMo4342focusSearchULY8qGw != null && objectRef.element != null) {
            if (Intrinsics.areEqual(boolMo4342focusSearchULY8qGw, true) && Intrinsics.areEqual(objectRef.element, true)) {
                return true;
            }
            if (FocusOwnerImplKt.m4353is1dFocusSearch3ESFkO8(focusDirection)) {
                return mo4339clearFocusI7lrPNg(false, true, false, focusDirection) && mo4344takeFocusaToIllA(focusDirection, null);
            }
            if (!ComposeUiFlags.isViewFocusFixEnabled && ((Boolean) this.onMoveFocusInterop.invoke(FocusDirection.m4320boximpl(focusDirection))).booleanValue()) {
                return true;
            }
        }
        return false;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    @Override // androidx.compose.ui.focus.FocusOwner
    public void releaseFocus() throws KotlinNothingValueException {
        if (ComposeUiFlags.isTrackFocusEnabled) {
            FocusTransactionsKt.clearFocus(this.rootFocusNode, true, true);
            return;
        }
        FocusTransactionManager focusTransactionManager = getFocusTransactionManager();
        if (focusTransactionManager.getOngoingTransaction()) {
            FocusTransactionsKt.clearFocus(this.rootFocusNode, true, true);
            return;
        }
        try {
            focusTransactionManager.beginTransaction();
            FocusTransactionsKt.clearFocus(this.rootFocusNode, true, true);
        } finally {
            focusTransactionManager.commitTransaction();
        }
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    /* JADX INFO: renamed from: requestFocusForOwner-7o62pno */
    public boolean mo4343requestFocusForOwner7o62pno(FocusDirection focusDirection, Rect previouslyFocusedRect) {
        return ((Boolean) this.onRequestFocusForOwner.invoke(focusDirection, previouslyFocusedRect)).booleanValue();
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public void scheduleInvalidation(FocusEventModifierNode node) {
        this.focusInvalidationManager.scheduleInvalidation(node);
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public void scheduleInvalidation(FocusPropertiesModifierNode node) {
        this.focusInvalidationManager.scheduleInvalidation(node);
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public void scheduleInvalidation(FocusTargetNode node) {
        this.focusInvalidationManager.scheduleInvalidation(node);
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public void scheduleInvalidationForOwner() {
        this.focusInvalidationManager.scheduleInvalidationForOwner();
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public void setActiveFocusTargetNode(FocusTargetNode focusTargetNode) {
        FocusTargetNode focusTargetNode2 = this.activeFocusTargetNode;
        this.activeFocusTargetNode = focusTargetNode;
        if (focusTargetNode == null || focusTargetNode2 != focusTargetNode) {
            setFocusCaptured(false);
        }
        if (ComposeUiFlags.isSemanticAutofillEnabled) {
            MutableObjectList<FocusListener> listeners = getListeners();
            Object[] objArr = listeners.content;
            int i = listeners._size;
            for (int i2 = 0; i2 < i; i2++) {
                ((FocusListener) objArr[i2]).onFocusChanged(focusTargetNode2, focusTargetNode);
            }
        }
    }

    @Override // androidx.compose.ui.focus.FocusOwner
    public void setFocusCaptured(boolean z) {
        if (!((z && getActiveFocusTargetNode() == null) ? false : true)) {
            InlineClassHelperKt.throwIllegalArgumentException("Cannot capture focus when the active focus target node is unset");
        }
        this.isFocusCaptured = z;
    }

    public final void setRootFocusNode$ui_release(FocusTargetNode focusTargetNode) {
        this.rootFocusNode = focusTargetNode;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.KotlinNothingValueException */
    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    @Override // androidx.compose.ui.focus.FocusOwner
    /* JADX INFO: renamed from: takeFocus-aToIllA */
    public boolean mo4344takeFocusaToIllA(final int focusDirection, Rect previouslyFocusedRect) throws NoWhenBranchMatchedException, KotlinNothingValueException {
        Boolean boolMo4342focusSearchULY8qGw = mo4342focusSearchULY8qGw(focusDirection, previouslyFocusedRect, new Function1<FocusTargetNode, Boolean>() { // from class: androidx.compose.ui.focus.FocusOwnerImpl$takeFocus$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public final Boolean invoke(FocusTargetNode focusTargetNode) {
                return Boolean.valueOf(focusTargetNode.mo4359requestFocus3ESFkO8(focusDirection));
            }
        });
        if (boolMo4342focusSearchULY8qGw != null) {
            return boolMo4342focusSearchULY8qGw.booleanValue();
        }
        return false;
    }
}
