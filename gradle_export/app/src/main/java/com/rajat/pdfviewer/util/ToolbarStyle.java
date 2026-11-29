package com.rajat.pdfviewer.util;

import android.content.Context;
import android.content.Intent;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.widget.TextView;
import androidx.appcompat.widget.Toolbar;
import androidx.core.content.ContextCompat;
import androidx.core.widget.TextViewCompat;
import com.facebook.places.model.PlaceFields;
import com.huawei.hms.support.api.entity.core.CommonCode;
import com.rajat.pdfviewer.PdfViewerActivity;
import com.rajat.pdfviewer.R;
import kotlin.Metadata;
import kotlin.UByte$$ExternalSyntheticBackport0;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ToolbarStyle.kt */
/* JADX INFO: loaded from: classes5.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0087\b\u0018\u0000 *2\u00020\u0001:\u0001*B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\u0006\u0010\b\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\u0005¢\u0006\u0004\b\f\u0010\rJ\u0016\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001dJ\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0005HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0007HÆ\u0003J\t\u0010!\u001a\u00020\u0005HÆ\u0003J\t\u0010\"\u001a\u00020\nHÆ\u0003J\t\u0010#\u001a\u00020\u0005HÆ\u0003JG\u0010$\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\b\b\u0002\u0010\b\u001a\u00020\u00052\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\u0005HÆ\u0001J\u0013\u0010%\u001a\u00020\u00032\b\u0010&\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010'\u001a\u00020\u0005HÖ\u0001J\t\u0010(\u001a\u00020)HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0011R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0011\u0010\u000b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0011¨\u0006+"}, d2 = {"Lcom/rajat/pdfviewer/util/ToolbarStyle;", "", "showToolbar", "", "toolbarColor", "", "backIcon", "Landroid/graphics/drawable/Drawable;", "titleTextStyle", "titleBehavior", "Lcom/rajat/pdfviewer/util/ToolbarTitleBehavior;", "downloadIconTint", "<init>", "(ZILandroid/graphics/drawable/Drawable;ILcom/rajat/pdfviewer/util/ToolbarTitleBehavior;I)V", "getShowToolbar", "()Z", "getToolbarColor", "()I", "getBackIcon", "()Landroid/graphics/drawable/Drawable;", "getTitleTextStyle", "getTitleBehavior", "()Lcom/rajat/pdfviewer/util/ToolbarTitleBehavior;", "getDownloadIconTint", "applyTo", "", "toolbar", "Landroidx/appcompat/widget/Toolbar;", "titleView", "Landroid/widget/TextView;", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "toString", "", "Companion", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final /* data */ class ToolbarStyle {
    private final Drawable backIcon;
    private final int downloadIconTint;
    private final boolean showToolbar;
    private final ToolbarTitleBehavior titleBehavior;
    private final int titleTextStyle;
    private final int toolbarColor;

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    public static final int $stable = 8;

    public static /* synthetic */ ToolbarStyle copy$default(ToolbarStyle toolbarStyle, boolean z, int i, Drawable drawable, int i2, ToolbarTitleBehavior toolbarTitleBehavior, int i3, int i4, Object obj) {
        if ((i4 & 1) != 0) {
            z = toolbarStyle.showToolbar;
        }
        if ((i4 & 2) != 0) {
            i = toolbarStyle.toolbarColor;
        }
        if ((i4 & 4) != 0) {
            drawable = toolbarStyle.backIcon;
        }
        if ((i4 & 8) != 0) {
            i2 = toolbarStyle.titleTextStyle;
        }
        if ((i4 & 16) != 0) {
            toolbarTitleBehavior = toolbarStyle.titleBehavior;
        }
        if ((i4 & 32) != 0) {
            i3 = toolbarStyle.downloadIconTint;
        }
        ToolbarTitleBehavior toolbarTitleBehavior2 = toolbarTitleBehavior;
        int i5 = i3;
        return toolbarStyle.copy(z, i, drawable, i2, toolbarTitleBehavior2, i5);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final boolean getShowToolbar() {
        return this.showToolbar;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final int getToolbarColor() {
        return this.toolbarColor;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final Drawable getBackIcon() {
        return this.backIcon;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final int getTitleTextStyle() {
        return this.titleTextStyle;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final ToolbarTitleBehavior getTitleBehavior() {
        return this.titleBehavior;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final int getDownloadIconTint() {
        return this.downloadIconTint;
    }

    public final ToolbarStyle copy(boolean showToolbar, int toolbarColor, Drawable backIcon, int titleTextStyle, ToolbarTitleBehavior titleBehavior, int downloadIconTint) {
        Intrinsics.checkNotNullParameter(titleBehavior, "titleBehavior");
        return new ToolbarStyle(showToolbar, toolbarColor, backIcon, titleTextStyle, titleBehavior, downloadIconTint);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ToolbarStyle)) {
            return false;
        }
        ToolbarStyle toolbarStyle = (ToolbarStyle) other;
        return this.showToolbar == toolbarStyle.showToolbar && this.toolbarColor == toolbarStyle.toolbarColor && Intrinsics.areEqual(this.backIcon, toolbarStyle.backIcon) && this.titleTextStyle == toolbarStyle.titleTextStyle && this.titleBehavior == toolbarStyle.titleBehavior && this.downloadIconTint == toolbarStyle.downloadIconTint;
    }

    public int hashCode() {
        int iM = ((UByte$$ExternalSyntheticBackport0.m(this.showToolbar) * 31) + this.toolbarColor) * 31;
        Drawable drawable = this.backIcon;
        return ((((((iM + (drawable == null ? 0 : drawable.hashCode())) * 31) + this.titleTextStyle) * 31) + this.titleBehavior.hashCode()) * 31) + this.downloadIconTint;
    }

    public String toString() {
        return "ToolbarStyle(showToolbar=" + this.showToolbar + ", toolbarColor=" + this.toolbarColor + ", backIcon=" + this.backIcon + ", titleTextStyle=" + this.titleTextStyle + ", titleBehavior=" + this.titleBehavior + ", downloadIconTint=" + this.downloadIconTint + ')';
    }

    public ToolbarStyle(boolean z, int i, Drawable drawable, int i2, ToolbarTitleBehavior titleBehavior, int i3) {
        Intrinsics.checkNotNullParameter(titleBehavior, "titleBehavior");
        this.showToolbar = z;
        this.toolbarColor = i;
        this.backIcon = drawable;
        this.titleTextStyle = i2;
        this.titleBehavior = titleBehavior;
        this.downloadIconTint = i3;
    }

    public final boolean getShowToolbar() {
        return this.showToolbar;
    }

    public final int getToolbarColor() {
        return this.toolbarColor;
    }

    public final Drawable getBackIcon() {
        return this.backIcon;
    }

    public final int getTitleTextStyle() {
        return this.titleTextStyle;
    }

    public final ToolbarTitleBehavior getTitleBehavior() {
        return this.titleBehavior;
    }

    public final int getDownloadIconTint() {
        return this.downloadIconTint;
    }

    public final void applyTo(Toolbar toolbar, TextView titleView) {
        Intrinsics.checkNotNullParameter(toolbar, "toolbar");
        Intrinsics.checkNotNullParameter(titleView, "titleView");
        toolbar.setBackgroundColor(this.toolbarColor);
        toolbar.setNavigationIcon(this.backIcon);
        toolbar.setVisibility(this.showToolbar ? 0 : 8);
        try {
            TextViewCompat.setTextAppearance(titleView, this.titleTextStyle);
        } catch (Exception unused) {
            TextViewCompat.setTextAppearance(titleView, R.style.pdfView_titleTextAppearance);
        }
        titleView.setSingleLine(this.titleBehavior.getIsSingleLine());
        titleView.setMaxLines(this.titleBehavior.getMaxLines());
        titleView.setEllipsize(this.titleBehavior.getEllipsize());
        if (this.titleBehavior.getEllipsize() == TextUtils.TruncateAt.MARQUEE) {
            titleView.setFocusable(true);
            titleView.setFocusableInTouchMode(true);
            titleView.requestFocus();
        }
    }

    /* JADX INFO: compiled from: ToolbarStyle.kt */
    @Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\b\u001a\u00020\t¨\u0006\n"}, d2 = {"Lcom/rajat/pdfviewer/util/ToolbarStyle$Companion;", "", "<init>", "()V", "from", "Lcom/rajat/pdfviewer/util/ToolbarStyle;", PlaceFields.CONTEXT, "Landroid/content/Context;", CommonCode.Resolution.HAS_RESOLUTION_FROM_APK, "Landroid/content/Intent;", "pdfViewer_release"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final ToolbarStyle from(Context context, Intent intent) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(intent, "intent");
            TypedArray typedArrayObtainStyledAttributes = context.getTheme().obtainStyledAttributes(R.styleable.PdfRendererView_toolbar);
            Intrinsics.checkNotNullExpressionValue(typedArrayObtainStyledAttributes, "obtainStyledAttributes(...)");
            boolean booleanFromTypedArray = ThemeUtils.INSTANCE.getBooleanFromTypedArray(typedArrayObtainStyledAttributes, R.styleable.PdfRendererView_toolbar_pdfView_showToolbar, true);
            Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(R.styleable.PdfRendererView_toolbar_pdfView_backIcon);
            if (drawable == null) {
                drawable = ContextCompat.getDrawable(context, R.drawable.pdf_viewer_ic_arrow_back);
            }
            Drawable drawable2 = drawable;
            int colorFromTypedArray = ThemeUtils.INSTANCE.getColorFromTypedArray(typedArrayObtainStyledAttributes, R.styleable.PdfRendererView_toolbar_pdfView_toolbarColor, ContextCompat.getColor(context, R.color.pdf_viewer_primary));
            int resIdFromTypedArray = ThemeUtils.INSTANCE.getResIdFromTypedArray(typedArrayObtainStyledAttributes, R.styleable.PdfRendererView_toolbar_pdfView_titleTextStyle, R.style.pdfView_titleTextAppearance);
            Integer numValueOf = Integer.valueOf(intent.getIntExtra(PdfViewerActivity.TITLE_BEHAVIOR, -1));
            if (numValueOf.intValue() == -1) {
                numValueOf = null;
            }
            int iIntValue = numValueOf != null ? numValueOf.intValue() : typedArrayObtainStyledAttributes.getInt(R.styleable.PdfRendererView_toolbar_pdfView_titleBehavior, ToolbarTitleBehavior.MULTI_LINE_WRAP.ordinal());
            int colorFromTypedArray2 = ThemeUtils.INSTANCE.getColorFromTypedArray(typedArrayObtainStyledAttributes, R.styleable.PdfRendererView_toolbar_pdfView_downloadIconTint, ContextCompat.getColor(context, android.R.color.white));
            typedArrayObtainStyledAttributes.recycle();
            return new ToolbarStyle(booleanFromTypedArray, colorFromTypedArray, drawable2, resIdFromTypedArray, ToolbarTitleBehavior.INSTANCE.fromXmlValue(iIntValue), colorFromTypedArray2);
        }
    }
}
