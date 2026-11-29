package androidx.compose.foundation;

import androidx.compose.ui.draw.CacheDrawModifierNode;
import androidx.compose.ui.draw.CacheDrawScope;
import androidx.compose.ui.draw.DrawModifierKt;
import androidx.compose.ui.draw.DrawResult;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.geometry.RoundRectKt;
import androidx.compose.ui.geometry.Size;
import androidx.compose.ui.graphics.BlendMode;
import androidx.compose.ui.graphics.Brush;
import androidx.compose.ui.graphics.Canvas;
import androidx.compose.ui.graphics.ClipOp;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorFilter;
import androidx.compose.ui.graphics.ImageBitmap;
import androidx.compose.ui.graphics.ImageBitmapConfig;
import androidx.compose.ui.graphics.ImageBitmapKt;
import androidx.compose.ui.graphics.Outline;
import androidx.compose.ui.graphics.Path;
import androidx.compose.ui.graphics.PathOperation;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.graphics.SolidColor;
import androidx.compose.ui.graphics.drawscope.CanvasDrawScope;
import androidx.compose.ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.ui.graphics.drawscope.DrawContext;
import androidx.compose.ui.graphics.drawscope.DrawScope;
import androidx.compose.ui.graphics.drawscope.Stroke;
import androidx.compose.ui.node.DelegatingNode;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.IntSize;
import androidx.compose.ui.unit.IntSizeKt;
import androidx.compose.ui.unit.LayoutDirection;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;

/* JADX INFO: compiled from: Border.kt */
/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes.dex */
@Metadata(d1 = {"\u0000^\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\b\u0000\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ,\u0010\u001e\u001a\u00020\u001f*\u00020 2\u0006\u0010\f\u001a\u00020\u00052\u0006\u0010!\u001a\u00020\"2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&H\u0002JF\u0010'\u001a\u00020\u001f*\u00020 2\u0006\u0010\f\u001a\u00020\u00052\u0006\u0010!\u001a\u00020(2\u0006\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020,2\u0006\u0010#\u001a\u00020$2\u0006\u0010%\u001a\u00020&H\u0002ø\u0001\u0000¢\u0006\u0004\b-\u0010.R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000R$\u0010\f\u001a\u00020\u00052\u0006\u0010\u000b\u001a\u00020\u0005@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R$\u0010\u0013\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\u0007@FX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0015\"\u0004\b\u0016\u0010\u0017R,\u0010\u0018\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u0003@FX\u0086\u000eø\u0001\u0000ø\u0001\u0001¢\u0006\u0010\n\u0002\u0010\u001d\u001a\u0004\b\u0019\u0010\u001a\"\u0004\b\u001b\u0010\u001c\u0082\u0002\u000b\n\u0005\b¡\u001e0\u0001\n\u0002\b!¨\u0006/"}, d2 = {"Landroidx/compose/foundation/BorderModifierNode;", "Landroidx/compose/ui/node/DelegatingNode;", "widthParameter", "Landroidx/compose/ui/unit/Dp;", "brushParameter", "Landroidx/compose/ui/graphics/Brush;", "shapeParameter", "Landroidx/compose/ui/graphics/Shape;", "(FLandroidx/compose/ui/graphics/Brush;Landroidx/compose/ui/graphics/Shape;Lkotlin/jvm/internal/DefaultConstructorMarker;)V", "borderCache", "Landroidx/compose/foundation/BorderCache;", "value", "brush", "getBrush", "()Landroidx/compose/ui/graphics/Brush;", "setBrush", "(Landroidx/compose/ui/graphics/Brush;)V", "drawWithCacheModifierNode", "Landroidx/compose/ui/draw/CacheDrawModifierNode;", "shape", "getShape", "()Landroidx/compose/ui/graphics/Shape;", "setShape", "(Landroidx/compose/ui/graphics/Shape;)V", "width", "getWidth-D9Ej5fM", "()F", "setWidth-0680j_4", "(F)V", "F", "drawGenericBorder", "Landroidx/compose/ui/draw/DrawResult;", "Landroidx/compose/ui/draw/CacheDrawScope;", "outline", "Landroidx/compose/ui/graphics/Outline$Generic;", "fillArea", "", "strokeWidth", "", "drawRoundRectBorder", "Landroidx/compose/ui/graphics/Outline$Rounded;", "topLeft", "Landroidx/compose/ui/geometry/Offset;", "borderSize", "Landroidx/compose/ui/geometry/Size;", "drawRoundRectBorder-JqoCqck", "(Landroidx/compose/ui/draw/CacheDrawScope;Landroidx/compose/ui/graphics/Brush;Landroidx/compose/ui/graphics/Outline$Rounded;JJZF)Landroidx/compose/ui/draw/DrawResult;", "foundation_release"}, k = 1, mv = {1, 9, 0}, xi = androidx.appcompat.R.styleable.AppCompatTheme_checkboxStyle)
public final class BorderModifierNode extends DelegatingNode {
    public static final int $stable = 8;
    private BorderCache borderCache;
    private Brush brush;
    private final CacheDrawModifierNode drawWithCacheModifierNode;
    private Shape shape;
    private float width;

    private BorderModifierNode(float f, Brush brush, Shape shape) {
        this.width = f;
        this.brush = brush;
        this.shape = shape;
        this.drawWithCacheModifierNode = (CacheDrawModifierNode) delegate(DrawModifierKt.CacheDrawModifierNode(new Function1<CacheDrawScope, DrawResult>() { // from class: androidx.compose.foundation.BorderModifierNode$drawWithCacheModifierNode$1
            {
                super(1);
            }

            /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
            public final DrawResult invoke(CacheDrawScope cacheDrawScope) throws NoWhenBranchMatchedException {
                if (cacheDrawScope.m4297toPx0680j_4(this.this$0.getWidth()) < 0.0f || Size.m4516getMinDimensionimpl(cacheDrawScope.m4288getSizeNHjbRc()) <= 0.0f) {
                    return BorderKt.drawContentWithoutBorder(cacheDrawScope);
                }
                float f2 = 2;
                float fMin = Math.min(Dp.equals-impl0(this.this$0.getWidth(), Dp.Companion.getHairline-D9Ej5fM()) ? 1.0f : (float) Math.ceil(cacheDrawScope.m4297toPx0680j_4(this.this$0.getWidth())), (float) Math.ceil(Size.m4516getMinDimensionimpl(cacheDrawScope.m4288getSizeNHjbRc()) / f2));
                float f3 = fMin / f2;
                long jM4440constructorimpl = Offset.m4440constructorimpl((((long) Float.floatToRawIntBits(f3)) << 32) | (((long) Float.floatToRawIntBits(f3)) & 4294967295L));
                long jM4508constructorimpl = Size.m4508constructorimpl((((long) Float.floatToRawIntBits(Float.intBitsToFloat((int) (cacheDrawScope.m4288getSizeNHjbRc() >> 32)) - fMin)) << 32) | (4294967295L & ((long) Float.floatToRawIntBits(Float.intBitsToFloat((int) (cacheDrawScope.m4288getSizeNHjbRc() & 4294967295L)) - fMin))));
                boolean z = f2 * fMin > Size.m4516getMinDimensionimpl(cacheDrawScope.m4288getSizeNHjbRc());
                Outline outlineMo396createOutlinePq9zytI = this.this$0.getShape().mo396createOutlinePq9zytI(cacheDrawScope.m4288getSizeNHjbRc(), cacheDrawScope.getLayoutDirection(), cacheDrawScope);
                if (outlineMo396createOutlinePq9zytI instanceof Outline.Generic) {
                    BorderModifierNode borderModifierNode = this.this$0;
                    return borderModifierNode.drawGenericBorder(cacheDrawScope, borderModifierNode.getBrush(), (Outline.Generic) outlineMo396createOutlinePq9zytI, z, fMin);
                }
                if (outlineMo396createOutlinePq9zytI instanceof Outline.Rounded) {
                    BorderModifierNode borderModifierNode2 = this.this$0;
                    return borderModifierNode2.m354drawRoundRectBorderJqoCqck(cacheDrawScope, borderModifierNode2.getBrush(), (Outline.Rounded) outlineMo396createOutlinePq9zytI, jM4440constructorimpl, jM4508constructorimpl, z, fMin);
                }
                if (outlineMo396createOutlinePq9zytI instanceof Outline.Rectangle) {
                    return BorderKt.m351drawRectBorderNsqcLGU(cacheDrawScope, this.this$0.getBrush(), jM4440constructorimpl, jM4508constructorimpl, z, fMin);
                }
                throw new NoWhenBranchMatchedException();
            }
        }));
    }

    public /* synthetic */ BorderModifierNode(float f, Brush brush, Shape shape, DefaultConstructorMarker defaultConstructorMarker) {
        this(f, brush, shape);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:26:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:40:0x0160  */
    public final DrawResult drawGenericBorder(CacheDrawScope cacheDrawScope, final Brush brush, final Outline.Generic generic, boolean z, float f) throws Throwable {
        int iM4951getArgb8888_sVssgQ;
        ColorFilter colorFilterM4764tintxETnrds$default;
        boolean z2;
        Rect rect;
        BorderCache borderCache;
        Ref.ObjectRef objectRef;
        ImageBitmap imageBitmap;
        Canvas canvas;
        CanvasDrawScope canvasDrawScope;
        CanvasDrawScope canvasDrawScope2;
        float f2;
        float f3;
        float f4;
        DrawContext drawContext;
        long jMo5241getSizeNHjbRc;
        DrawContext drawContext2;
        long j;
        if (z) {
            return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode.drawGenericBorder.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                    invoke((ContentDrawScope) obj);
                    return Unit.INSTANCE;
                }

                public final void invoke(ContentDrawScope contentDrawScope) {
                    contentDrawScope.drawContent();
                    DrawScope.CC.m5314drawPathGBMwjPU$default(contentDrawScope, generic.getPath(), brush, 0.0f, null, null, 0, 60, null);
                }
            });
        }
        if (brush instanceof SolidColor) {
            iM4951getArgb8888_sVssgQ = ImageBitmapConfig.INSTANCE.m4950getAlpha8_sVssgQ();
            colorFilterM4764tintxETnrds$default = ColorFilter.Companion.m4764tintxETnrds$default(ColorFilter.INSTANCE, Color.m4722copywmQWz5c$default(((SolidColor) brush).getValue(), 1.0f, 0.0f, 0.0f, 0.0f, 14, null), 0, 2, null);
        } else {
            iM4951getArgb8888_sVssgQ = ImageBitmapConfig.INSTANCE.m4951getArgb8888_sVssgQ();
            colorFilterM4764tintxETnrds$default = null;
        }
        int i = iM4951getArgb8888_sVssgQ;
        Rect bounds = generic.getPath().getBounds();
        if (this.borderCache == null) {
            this.borderCache = new BorderCache(null, null, null, null, 15, null);
        }
        BorderCache borderCache2 = this.borderCache;
        Intrinsics.checkNotNull(borderCache2);
        Path pathObtainPath = borderCache2.obtainPath();
        pathObtainPath.reset();
        Path.CC.addRect$default(pathObtainPath, bounds, null, 2, null);
        pathObtainPath.mo4582opN5in7k0(pathObtainPath, generic.getPath(), PathOperation.INSTANCE.m5024getDifferenceb3I0S0c());
        Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
        final long j2 = IntSize.constructor-impl((((long) ((int) Math.ceil(bounds.getBottom() - bounds.getTop()))) & 4294967295L) | (((long) ((int) Math.ceil(bounds.getRight() - bounds.getLeft()))) << 32));
        BorderCache borderCache3 = this.borderCache;
        Intrinsics.checkNotNull(borderCache3);
        ImageBitmap imageBitmap2 = borderCache3.imageBitmap;
        Canvas canvas2 = borderCache3.canvas;
        ImageBitmapConfig imageBitmapConfigM4943boximpl = imageBitmap2 != null ? ImageBitmapConfig.m4943boximpl(imageBitmap2.mo4557getConfig_sVssgQ()) : null;
        if (!(imageBitmapConfigM4943boximpl == null ? false : ImageBitmapConfig.m4946equalsimpl0(imageBitmapConfigM4943boximpl.m4949unboximpl(), ImageBitmapConfig.INSTANCE.m4951getArgb8888_sVssgQ()))) {
            z2 = ImageBitmapConfig.m4945equalsimpl(i, imageBitmap2 != null ? ImageBitmapConfig.m4943boximpl(imageBitmap2.mo4557getConfig_sVssgQ()) : null);
        }
        try {
            try {
                try {
                    try {
                        if (imageBitmap2 != null && canvas2 != null) {
                            rect = bounds;
                            if (Float.intBitsToFloat((int) (cacheDrawScope.m4288getSizeNHjbRc() >> 32)) <= imageBitmap2.getWidth() && Float.intBitsToFloat((int) (cacheDrawScope.m4288getSizeNHjbRc() & 4294967295L)) <= imageBitmap2.getHeight() && z2) {
                                borderCache = borderCache3;
                                objectRef = objectRef2;
                                canvas = canvas2;
                                imageBitmap = imageBitmap2;
                            }
                            canvasDrawScope = borderCache.canvasDrawScope;
                            if (canvasDrawScope == null) {
                                canvasDrawScope = new CanvasDrawScope();
                                borderCache.canvasDrawScope = canvasDrawScope;
                            }
                            CanvasDrawScope canvasDrawScope3 = canvasDrawScope;
                            long j3 = IntSizeKt.toSize-ozmzZPI(j2);
                            LayoutDirection layoutDirection = cacheDrawScope.getLayoutDirection();
                            CanvasDrawScope.DrawParams drawParams = canvasDrawScope3.getDrawParams();
                            Density density = drawParams.getDensity();
                            LayoutDirection layoutDirection2 = drawParams.getLayoutDirection();
                            Canvas canvas3 = drawParams.getCanvas();
                            long size = drawParams.getSize();
                            CanvasDrawScope.DrawParams drawParams2 = canvasDrawScope3.getDrawParams();
                            drawParams2.setDensity(cacheDrawScope);
                            drawParams2.setLayoutDirection(layoutDirection);
                            drawParams2.setCanvas(canvas);
                            drawParams2.m5240setSizeuvyYCjk(j3);
                            canvas.save();
                            canvasDrawScope2 = canvasDrawScope3;
                            DrawScope.CC.m5319drawRectnJ9OG0$default(canvasDrawScope2, Color.INSTANCE.m4749getBlack0d7_KjU(), 0L, j3, 0.0f, null, null, BlendMode.INSTANCE.m4638getClear0nO6VwU(), 58, null);
                            f2 = -rect.getLeft();
                            f3 = -rect.getTop();
                            canvasDrawScope2.getDrawContext().getTransform().translate(f2, f3);
                            ImageBitmap imageBitmap3 = imageBitmap;
                            f4 = f3;
                            final ColorFilter colorFilter = colorFilterM4764tintxETnrds$default;
                            Canvas canvas4 = canvas;
                            DrawScope.CC.m5314drawPathGBMwjPU$default(canvasDrawScope2, generic.getPath(), brush, 0.0f, new Stroke(f * 2, 0.0f, 0, 0, null, 30, null), null, 0, 52, null);
                            float f5 = 1;
                            float fIntBitsToFloat = (Float.intBitsToFloat((int) (canvasDrawScope2.mo5222getSizeNHjbRc() >> 32)) + f5) / Float.intBitsToFloat((int) (canvasDrawScope2.mo5222getSizeNHjbRc() >> 32));
                            float fIntBitsToFloat2 = (Float.intBitsToFloat((int) (canvasDrawScope2.mo5222getSizeNHjbRc() & 4294967295L)) + f5) / Float.intBitsToFloat((int) (canvasDrawScope2.mo5222getSizeNHjbRc() & 4294967295L));
                            long jMo5221getCenterF1C5BW0 = canvasDrawScope2.mo5221getCenterF1C5BW0();
                            drawContext = canvasDrawScope2.getDrawContext();
                            jMo5241getSizeNHjbRc = drawContext.mo5241getSizeNHjbRc();
                            drawContext.getCanvas().save();
                            drawContext.getTransform().mo5248scale0AR0LA0(fIntBitsToFloat, fIntBitsToFloat2, jMo5221getCenterF1C5BW0);
                            final Ref.ObjectRef objectRef3 = objectRef;
                            j = jMo5241getSizeNHjbRc;
                            DrawScope.CC.m5314drawPathGBMwjPU$default(canvasDrawScope2, pathObtainPath, brush, 0.0f, null, null, BlendMode.INSTANCE.m4638getClear0nO6VwU(), 28, null);
                            drawContext.getCanvas().restore();
                            drawContext.mo5242setSizeuvyYCjk(j);
                            canvasDrawScope2.getDrawContext().getTransform().translate(-f2, -f4);
                            canvas4.restore();
                            CanvasDrawScope.DrawParams drawParams3 = canvasDrawScope3.getDrawParams();
                            drawParams3.setDensity(density);
                            drawParams3.setLayoutDirection(layoutDirection2);
                            drawParams3.setCanvas(canvas3);
                            drawParams3.m5240setSizeuvyYCjk(size);
                            imageBitmap3.prepareToDraw();
                            objectRef3.element = imageBitmap3;
                            final Rect rect2 = rect;
                            return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode.drawGenericBorder.3
                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                {
                                    super(1);
                                }

                                public /* bridge */ /* synthetic */ Object invoke(Object obj) throws Throwable {
                                    invoke((ContentDrawScope) obj);
                                    return Unit.INSTANCE;
                                }

                                public final void invoke(ContentDrawScope contentDrawScope) throws Throwable {
                                    float f6;
                                    float f7;
                                    contentDrawScope.drawContent();
                                    ContentDrawScope contentDrawScope2 = contentDrawScope;
                                    float left = rect2.getLeft();
                                    float top = rect2.getTop();
                                    Ref.ObjectRef<ImageBitmap> objectRef4 = objectRef3;
                                    long j4 = j2;
                                    ColorFilter colorFilter2 = colorFilter;
                                    contentDrawScope2.getDrawContext().getTransform().translate(left, top);
                                    try {
                                        f6 = left;
                                        try {
                                            DrawScope.CC.m5308drawImageAZ2fEMs$default(contentDrawScope2, (ImageBitmap) objectRef4.element, 0L, j4, 0L, 0L, 0.0f, null, colorFilter2, 0, 0, 890, null);
                                            contentDrawScope2.getDrawContext().getTransform().translate(-f6, -top);
                                        } catch (Throwable th) {
                                            th = th;
                                            f7 = top;
                                            contentDrawScope2.getDrawContext().getTransform().translate(-f6, -f7);
                                            throw th;
                                        }
                                    } catch (Throwable th2) {
                                        th = th2;
                                        f6 = left;
                                        f7 = top;
                                    }
                                }
                            });
                        }
                        rect = bounds;
                        DrawScope.CC.m5314drawPathGBMwjPU$default(canvasDrawScope2, pathObtainPath, brush, 0.0f, null, null, BlendMode.INSTANCE.m4638getClear0nO6VwU(), 28, null);
                        drawContext.getCanvas().restore();
                        drawContext.mo5242setSizeuvyYCjk(j);
                        canvasDrawScope2.getDrawContext().getTransform().translate(-f2, -f4);
                        canvas4.restore();
                        CanvasDrawScope.DrawParams drawParams4 = canvasDrawScope3.getDrawParams();
                        drawParams4.setDensity(density);
                        drawParams4.setLayoutDirection(layoutDirection2);
                        drawParams4.setCanvas(canvas3);
                        drawParams4.m5240setSizeuvyYCjk(size);
                        imageBitmap3.prepareToDraw();
                        objectRef3.element = imageBitmap3;
                        final Rect rect3 = rect;
                        return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode.drawGenericBorder.3
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(1);
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object obj) throws Throwable {
                                invoke((ContentDrawScope) obj);
                                return Unit.INSTANCE;
                            }

                            public final void invoke(ContentDrawScope contentDrawScope) throws Throwable {
                                float f6;
                                float f7;
                                contentDrawScope.drawContent();
                                ContentDrawScope contentDrawScope2 = contentDrawScope;
                                float left = rect3.getLeft();
                                float top = rect3.getTop();
                                Ref.ObjectRef<ImageBitmap> objectRef4 = objectRef3;
                                long j4 = j2;
                                ColorFilter colorFilter2 = colorFilter;
                                contentDrawScope2.getDrawContext().getTransform().translate(left, top);
                                try {
                                    f6 = left;
                                    try {
                                        DrawScope.CC.m5308drawImageAZ2fEMs$default(contentDrawScope2, (ImageBitmap) objectRef4.element, 0L, j4, 0L, 0L, 0.0f, null, colorFilter2, 0, 0, 890, null);
                                        contentDrawScope2.getDrawContext().getTransform().translate(-f6, -top);
                                    } catch (Throwable th) {
                                        th = th;
                                        f7 = top;
                                        contentDrawScope2.getDrawContext().getTransform().translate(-f6, -f7);
                                        throw th;
                                    }
                                } catch (Throwable th2) {
                                    th = th2;
                                    f6 = left;
                                    f7 = top;
                                }
                            }
                        });
                    } catch (Throwable th) {
                        th = th;
                        drawContext2 = drawContext;
                        drawContext2.getCanvas().restore();
                        drawContext2.mo5242setSizeuvyYCjk(j);
                        throw th;
                    }
                    drawContext.getTransform().mo5248scale0AR0LA0(fIntBitsToFloat, fIntBitsToFloat2, jMo5221getCenterF1C5BW0);
                    final Ref.ObjectRef<ImageBitmap> objectRef4 = objectRef;
                    j = jMo5241getSizeNHjbRc;
                } catch (Throwable th2) {
                    th = th2;
                    drawContext2 = drawContext;
                    j = jMo5241getSizeNHjbRc;
                }
                DrawScope.CC.m5314drawPathGBMwjPU$default(canvasDrawScope2, generic.getPath(), brush, 0.0f, new Stroke(f * 2, 0.0f, 0, 0, null, 30, null), null, 0, 52, null);
                float f6 = 1;
                float fIntBitsToFloat3 = (Float.intBitsToFloat((int) (canvasDrawScope2.mo5222getSizeNHjbRc() >> 32)) + f6) / Float.intBitsToFloat((int) (canvasDrawScope2.mo5222getSizeNHjbRc() >> 32));
                float fIntBitsToFloat4 = (Float.intBitsToFloat((int) (canvasDrawScope2.mo5222getSizeNHjbRc() & 4294967295L)) + f6) / Float.intBitsToFloat((int) (canvasDrawScope2.mo5222getSizeNHjbRc() & 4294967295L));
                long jMo5221getCenterF1C5BW1 = canvasDrawScope2.mo5221getCenterF1C5BW0();
                drawContext = canvasDrawScope2.getDrawContext();
                jMo5241getSizeNHjbRc = drawContext.mo5241getSizeNHjbRc();
                drawContext.getCanvas().save();
            } catch (Throwable th3) {
                th = th3;
                canvasDrawScope2.getDrawContext().getTransform().translate(-f2, -f4);
                throw th;
            }
            ImageBitmap imageBitmap4 = imageBitmap;
            f4 = f3;
            final ColorFilter colorFilter2 = colorFilterM4764tintxETnrds$default;
            Canvas canvas5 = canvas;
        } catch (Throwable th4) {
            th = th4;
            f4 = f3;
        }
        borderCache = borderCache3;
        objectRef = objectRef2;
        ImageBitmap imageBitmapM4956ImageBitmapx__hDU$default = ImageBitmapKt.m4956ImageBitmapx__hDU$default((int) (j2 >> 32), (int) (j2 & 4294967295L), i, false, null, 24, null);
        borderCache.imageBitmap = imageBitmapM4956ImageBitmapx__hDU$default;
        Canvas Canvas = androidx.compose.ui.graphics.CanvasKt.Canvas(imageBitmapM4956ImageBitmapx__hDU$default);
        borderCache.canvas = Canvas;
        imageBitmap = imageBitmapM4956ImageBitmapx__hDU$default;
        canvas = Canvas;
        canvasDrawScope = borderCache.canvasDrawScope;
        if (canvasDrawScope == null) {
            canvasDrawScope = new CanvasDrawScope();
            borderCache.canvasDrawScope = canvasDrawScope;
        }
        CanvasDrawScope canvasDrawScope4 = canvasDrawScope;
        long j4 = IntSizeKt.toSize-ozmzZPI(j2);
        LayoutDirection layoutDirection3 = cacheDrawScope.getLayoutDirection();
        CanvasDrawScope.DrawParams drawParams5 = canvasDrawScope4.getDrawParams();
        Density density2 = drawParams5.getDensity();
        LayoutDirection layoutDirection4 = drawParams5.getLayoutDirection();
        Canvas canvas6 = drawParams5.getCanvas();
        long size2 = drawParams5.getSize();
        CanvasDrawScope.DrawParams drawParams6 = canvasDrawScope4.getDrawParams();
        drawParams6.setDensity(cacheDrawScope);
        drawParams6.setLayoutDirection(layoutDirection3);
        drawParams6.setCanvas(canvas);
        drawParams6.m5240setSizeuvyYCjk(j4);
        canvas.save();
        canvasDrawScope2 = canvasDrawScope4;
        DrawScope.CC.m5319drawRectnJ9OG0$default(canvasDrawScope2, Color.INSTANCE.m4749getBlack0d7_KjU(), 0L, j4, 0.0f, null, null, BlendMode.INSTANCE.m4638getClear0nO6VwU(), 58, null);
        f2 = -rect.getLeft();
        f3 = -rect.getTop();
        canvasDrawScope2.getDrawContext().getTransform().translate(f2, f3);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: drawRoundRectBorder-JqoCqck, reason: not valid java name */
    public final DrawResult m354drawRoundRectBorderJqoCqck(CacheDrawScope cacheDrawScope, final Brush brush, Outline.Rounded rounded, final long j, final long j2, final boolean z, final float f) {
        if (RoundRectKt.isSimple(rounded.getRoundRect())) {
            final long jM4498getTopLeftCornerRadiuskKHJgLs = rounded.getRoundRect().m4498getTopLeftCornerRadiuskKHJgLs();
            final float f2 = f / 2;
            final Stroke stroke = new Stroke(f, 0.0f, 0, 0, null, 30, null);
            return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode$drawRoundRectBorder$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj) throws Throwable {
                    invoke((ContentDrawScope) obj);
                    return Unit.INSTANCE;
                }

                public final void invoke(ContentDrawScope contentDrawScope) throws Throwable {
                    DrawContext drawContext;
                    long j3;
                    contentDrawScope.drawContent();
                    if (z) {
                        DrawScope.CC.m5320drawRoundRectZuiqVtQ$default(contentDrawScope, brush, 0L, 0L, jM4498getTopLeftCornerRadiuskKHJgLs, 0.0f, null, null, 0, 246, null);
                        return;
                    }
                    float fIntBitsToFloat = Float.intBitsToFloat((int) (jM4498getTopLeftCornerRadiuskKHJgLs >> 32));
                    float f3 = f2;
                    if (fIntBitsToFloat >= f3) {
                        DrawScope.CC.m5320drawRoundRectZuiqVtQ$default(contentDrawScope, brush, j, j2, BorderKt.m352shrinkKibmq7A(jM4498getTopLeftCornerRadiuskKHJgLs, f3), 0.0f, stroke, null, 0, 208, null);
                        return;
                    }
                    ContentDrawScope contentDrawScope2 = contentDrawScope;
                    float f4 = f;
                    float fIntBitsToFloat2 = Float.intBitsToFloat((int) (contentDrawScope.mo5222getSizeNHjbRc() >> 32)) - f;
                    float fIntBitsToFloat3 = Float.intBitsToFloat((int) (contentDrawScope.mo5222getSizeNHjbRc() & 4294967295L)) - f;
                    int iM4711getDifferencertfAjoo = ClipOp.INSTANCE.m4711getDifferencertfAjoo();
                    Brush brush2 = brush;
                    long j4 = jM4498getTopLeftCornerRadiuskKHJgLs;
                    DrawContext drawContext2 = contentDrawScope2.getDrawContext();
                    long jMo5241getSizeNHjbRc = drawContext2.mo5241getSizeNHjbRc();
                    drawContext2.getCanvas().save();
                    try {
                        drawContext2.getTransform().mo5244clipRectN_I0leg(f4, f4, fIntBitsToFloat2, fIntBitsToFloat3, iM4711getDifferencertfAjoo);
                        drawContext = drawContext2;
                        try {
                            DrawScope.CC.m5320drawRoundRectZuiqVtQ$default(contentDrawScope2, brush2, 0L, 0L, j4, 0.0f, null, null, 0, 246, null);
                            drawContext.getCanvas().restore();
                            drawContext.mo5242setSizeuvyYCjk(jMo5241getSizeNHjbRc);
                        } catch (Throwable th) {
                            th = th;
                            j3 = jMo5241getSizeNHjbRc;
                            drawContext.getCanvas().restore();
                            drawContext.mo5242setSizeuvyYCjk(j3);
                            throw th;
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        drawContext = drawContext2;
                        j3 = jMo5241getSizeNHjbRc;
                    }
                }
            });
        }
        if (this.borderCache == null) {
            this.borderCache = new BorderCache(null, null, null, null, 15, null);
        }
        BorderCache borderCache = this.borderCache;
        Intrinsics.checkNotNull(borderCache);
        final Path pathCreateRoundRectPath = BorderKt.createRoundRectPath(borderCache.obtainPath(), rounded.getRoundRect(), f, z);
        return cacheDrawScope.onDrawWithContent(new Function1<ContentDrawScope, Unit>() { // from class: androidx.compose.foundation.BorderModifierNode$drawRoundRectBorder$2
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object obj) {
                invoke((ContentDrawScope) obj);
                return Unit.INSTANCE;
            }

            public final void invoke(ContentDrawScope contentDrawScope) {
                contentDrawScope.drawContent();
                DrawScope.CC.m5314drawPathGBMwjPU$default(contentDrawScope, pathCreateRoundRectPath, brush, 0.0f, null, null, 0, 60, null);
            }
        });
    }

    public final Brush getBrush() {
        return this.brush;
    }

    public final Shape getShape() {
        return this.shape;
    }

    /* JADX INFO: renamed from: getWidth-D9Ej5fM, reason: not valid java name and from getter */
    public final float getWidth() {
        return this.width;
    }

    public final void setBrush(Brush brush) {
        if (Intrinsics.areEqual(this.brush, brush)) {
            return;
        }
        this.brush = brush;
        this.drawWithCacheModifierNode.invalidateDrawCache();
    }

    public final void setShape(Shape shape) {
        if (Intrinsics.areEqual(this.shape, shape)) {
            return;
        }
        this.shape = shape;
        this.drawWithCacheModifierNode.invalidateDrawCache();
    }

    /* JADX INFO: renamed from: setWidth-0680j_4, reason: not valid java name */
    public final void m356setWidth0680j_4(float f) {
        if (Dp.equals-impl0(this.width, f)) {
            return;
        }
        this.width = f;
        this.drawWithCacheModifierNode.invalidateDrawCache();
    }
}
