package it.orsozoxi.android.orsonotes;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.util.DisplayMetrics;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.SeekBar;
import androidx.fragment.app.Fragment;
import com.afollestad.materialdialogs.DialogAction;
import com.afollestad.materialdialogs.MaterialDialog;
import com.larswerkman.holocolorpicker.ColorPicker;
import com.larswerkman.holocolorpicker.OpacityBar;
import com.larswerkman.holocolorpicker.SVBar;
import it.feio.android.checklistview.utils.AlphaManager;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.models.ONStyle;
import it.orsozoxi.android.orsonotes.models.listeners.OnDrawChangedListener;
import it.orsozoxi.android.orsonotes.models.views.SketchView;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.util.Objects;

/* JADX INFO: loaded from: classes5.dex */
public class SketchFragment extends Fragment implements OnDrawChangedListener {
    ImageView erase;
    ImageView eraser;
    private ImageView eraserImageView;
    private ColorPicker mColorPicker;
    SketchView mSketchView;
    private View popupEraserLayout;
    private View popupLayout;
    ImageView redo;
    private int seekBarEraserProgress;
    private int seekBarStrokeProgress;
    private int size;
    ImageView stroke;
    private ImageView strokeImageView;
    ImageView undo;

    @Override // androidx.fragment.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setHasOptionsMenu(true);
        setRetainInstance(false);
    }

    @Override // androidx.fragment.app.Fragment
    public void onStart() {
        super.onStart();
    }

    @Override // androidx.fragment.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        View viewInflate = layoutInflater.inflate(R.layout.fragment_sketch, viewGroup, false);
        this.stroke = (ImageView) viewInflate.findViewById(R.id.sketch_stroke);
        this.eraser = (ImageView) viewInflate.findViewById(R.id.sketch_eraser);
        this.mSketchView = (SketchView) viewInflate.findViewById(R.id.drawing);
        this.undo = (ImageView) viewInflate.findViewById(R.id.sketch_undo);
        this.redo = (ImageView) viewInflate.findViewById(R.id.sketch_redo);
        this.erase = (ImageView) viewInflate.findViewById(R.id.sketch_erase);
        return viewInflate;
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        getMainActivity().getToolbar().setNavigationOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.SketchFragment$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7712xfb811246(view);
            }
        });
        this.mSketchView.setOnDrawChangedListener(this);
        Uri uri = (Uri) getArguments().getParcelable("base");
        if (uri != null) {
            try {
                this.mSketchView.setBackgroundBitmap(getActivity(), BitmapFactory.decodeStream(getActivity().getContentResolver().openInputStream(uri)));
            } catch (FileNotFoundException e) {
                LogDelegate.e("Error replacing sketch bitmap background", e);
            }
        }
        if (getMainActivity().getSupportActionBar() != null) {
            getMainActivity().getSupportActionBar().setDisplayShowTitleEnabled(true);
            getMainActivity().getSupportActionBar().setTitle(R.string.title_activity_sketch);
            getMainActivity().getSupportActionBar().setDisplayHomeAsUpEnabled(true);
        }
        this.stroke.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.SketchFragment$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7713xb4f89fe5(view);
            }
        });
        AlphaManager.setAlpha(this.eraser, 0.4f);
        this.eraser.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.SketchFragment$$ExternalSyntheticLambda3
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7714x6e702d84(view);
            }
        });
        this.undo.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.SketchFragment$$ExternalSyntheticLambda4
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7715x27e7bb23(view);
            }
        });
        this.redo.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.SketchFragment$$ExternalSyntheticLambda5
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m7716xe15f48c2(view);
            }
        });
        this.erase.setOnClickListener(new AnonymousClass1());
        this.popupLayout = ((LayoutInflater) getActivity().getSystemService("layout_inflater")).inflate(R.layout.popup_sketch_stroke, (ViewGroup) null);
        this.popupEraserLayout = ((LayoutInflater) getActivity().getSystemService("layout_inflater")).inflate(R.layout.popup_sketch_eraser, (ViewGroup) null);
        this.strokeImageView = (ImageView) this.popupLayout.findViewById(R.id.stroke_circle);
        Drawable drawable = getResources().getDrawable(R.drawable.circle);
        this.size = drawable.getIntrinsicWidth();
        this.eraserImageView = (ImageView) this.popupEraserLayout.findViewById(R.id.stroke_circle);
        this.size = drawable.getIntrinsicWidth();
        setSeekbarProgress(7, 0);
        setSeekbarProgress(50, 1);
        ColorPicker colorPicker = (ColorPicker) this.popupLayout.findViewById(R.id.stroke_color_picker);
        this.mColorPicker = colorPicker;
        colorPicker.addSVBar((SVBar) this.popupLayout.findViewById(R.id.svbar));
        this.mColorPicker.addOpacityBar((OpacityBar) this.popupLayout.findViewById(R.id.opacitybar));
        ColorPicker colorPicker2 = this.mColorPicker;
        final SketchView sketchView = this.mSketchView;
        Objects.requireNonNull(sketchView);
        colorPicker2.setOnColorChangedListener(new ColorPicker.OnColorChangedListener() { // from class: it.orsozoxi.android.orsonotes.SketchFragment$$ExternalSyntheticLambda6
            @Override // com.larswerkman.holocolorpicker.ColorPicker.OnColorChangedListener
            public final void onColorChanged(int i) {
                sketchView.setStrokeColor(i);
            }
        });
        this.mColorPicker.setColor(this.mSketchView.getStrokeColor());
        this.mColorPicker.setOldCenterColor(this.mSketchView.getStrokeColor());
    }

    /* JADX INFO: renamed from: lambda$onActivityCreated$0$it-orsozoxi-android-orsonotes-SketchFragment, reason: not valid java name */
    /* synthetic */ void m7712xfb811246(View view) {
        requireActivity().getOnBackPressedDispatcher().onBackPressed();
    }

    /* JADX INFO: renamed from: lambda$onActivityCreated$1$it-orsozoxi-android-orsonotes-SketchFragment, reason: not valid java name */
    /* synthetic */ void m7713xb4f89fe5(View view) {
        if (this.mSketchView.getMode() == 0) {
            showPopup(view, 0);
            return;
        }
        this.mSketchView.setMode(0);
        AlphaManager.setAlpha(this.eraser, 0.4f);
        AlphaManager.setAlpha(this.stroke, 1.0f);
    }

    /* JADX INFO: renamed from: lambda$onActivityCreated$2$it-orsozoxi-android-orsonotes-SketchFragment, reason: not valid java name */
    /* synthetic */ void m7714x6e702d84(View view) {
        if (this.mSketchView.getMode() == 1) {
            showPopup(view, 1);
            return;
        }
        this.mSketchView.setMode(1);
        AlphaManager.setAlpha(this.stroke, 0.4f);
        AlphaManager.setAlpha(this.eraser, 1.0f);
    }

    /* JADX INFO: renamed from: lambda$onActivityCreated$3$it-orsozoxi-android-orsonotes-SketchFragment, reason: not valid java name */
    /* synthetic */ void m7715x27e7bb23(View view) {
        this.mSketchView.undo();
    }

    /* JADX INFO: renamed from: lambda$onActivityCreated$4$it-orsozoxi-android-orsonotes-SketchFragment, reason: not valid java name */
    /* synthetic */ void m7716xe15f48c2(View view) {
        this.mSketchView.redo();
    }

    /* JADX INFO: renamed from: it.orsozoxi.android.orsonotes.SketchFragment$1, reason: invalid class name */
    class AnonymousClass1 implements View.OnClickListener {
        AnonymousClass1() {
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            askForErase();
        }

        private void askForErase() {
            new MaterialDialog.Builder(SketchFragment.this.getActivity()).content(R.string.erase_sketch).positiveText(R.string.confirm).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.SketchFragment$1$$ExternalSyntheticLambda0
                @Override // com.afollestad.materialdialogs.MaterialDialog.SingleButtonCallback
                public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                    this.f$0.m7718xb3e9ba97(materialDialog, dialogAction);
                }
            }).build().show();
        }

        /* JADX INFO: renamed from: lambda$askForErase$0$it-orsozoxi-android-orsonotes-SketchFragment$1, reason: not valid java name */
        /* synthetic */ void m7718xb3e9ba97(MaterialDialog materialDialog, DialogAction dialogAction) {
            SketchFragment.this.mSketchView.erase();
        }
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() == 16908332) {
            requireActivity().getOnBackPressedDispatcher().onBackPressed();
        } else {
            LogDelegate.e("Wrong element choosen: " + menuItem.getItemId());
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public void save() {
        Bitmap bitmap = this.mSketchView.getBitmap();
        if (bitmap != null) {
            try {
                Uri uri = (Uri) getArguments().getParcelable("output");
                File file = new File(uri.getPath());
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                bitmap.compress(Bitmap.CompressFormat.PNG, 90, fileOutputStream);
                fileOutputStream.close();
                if (file.exists()) {
                    getMainActivity().sketchUri = uri;
                } else {
                    getMainActivity().showMessage(R.string.error, ONStyle.ALERT);
                }
            } catch (Exception e) {
                LogDelegate.e("Error writing sketch image data", e);
            }
        }
    }

    private void showPopup(View view, final int i) {
        View viewFindViewById;
        boolean z = i == 1;
        final int color = this.mColorPicker.getColor();
        getActivity().getWindowManager().getDefaultDisplay().getMetrics(new DisplayMetrics());
        PopupWindow popupWindow = new PopupWindow(getActivity());
        popupWindow.setContentView(z ? this.popupEraserLayout : this.popupLayout);
        popupWindow.setWidth(-2);
        popupWindow.setHeight(-2);
        popupWindow.setFocusable(true);
        popupWindow.setOnDismissListener(new PopupWindow.OnDismissListener() { // from class: it.orsozoxi.android.orsonotes.SketchFragment$$ExternalSyntheticLambda0
            @Override // android.widget.PopupWindow.OnDismissListener
            public final void onDismiss() {
                this.f$0.m7717lambda$showPopup$5$itorsozoxiandroidorsonotesSketchFragment(color);
            }
        });
        popupWindow.setBackgroundDrawable(new BitmapDrawable());
        popupWindow.showAsDropDown(view);
        if (z) {
            viewFindViewById = this.popupEraserLayout.findViewById(R.id.stroke_seekbar);
        } else {
            viewFindViewById = this.popupLayout.findViewById(R.id.stroke_seekbar);
        }
        SeekBar seekBar = (SeekBar) viewFindViewById;
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: it.orsozoxi.android.orsonotes.SketchFragment.2
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i2, boolean z2) {
                SketchFragment.this.setSeekbarProgress(i2, i);
            }
        });
        seekBar.setProgress(z ? this.seekBarEraserProgress : this.seekBarStrokeProgress);
    }

    /* JADX INFO: renamed from: lambda$showPopup$5$it-orsozoxi-android-orsonotes-SketchFragment, reason: not valid java name */
    /* synthetic */ void m7717lambda$showPopup$5$itorsozoxiandroidorsonotesSketchFragment(int i) {
        if (this.mColorPicker.getColor() != i) {
            this.mColorPicker.setOldCenterColor(i);
        }
    }

    protected void setSeekbarProgress(int i, int i2) {
        int i3 = i > 1 ? i : 1;
        int iRound = Math.round((this.size / 100.0f) * i3);
        int i4 = (this.size - iRound) / 2;
        LogDelegate.v("Stroke size " + iRound + " (" + i3 + "%)");
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(iRound, iRound);
        layoutParams.setMargins(i4, i4, i4, i4);
        if (i2 == 0) {
            this.strokeImageView.setLayoutParams(layoutParams);
            this.seekBarStrokeProgress = i;
        } else {
            this.eraserImageView.setLayoutParams(layoutParams);
            this.seekBarEraserProgress = i;
        }
        this.mSketchView.setSize(iRound, i2);
    }

    @Override // it.orsozoxi.android.orsonotes.models.listeners.OnDrawChangedListener
    public void onDrawChanged() {
        if (this.mSketchView.getPaths().isEmpty()) {
            AlphaManager.setAlpha(this.undo, 1.0f);
        } else {
            AlphaManager.setAlpha(this.undo, 0.4f);
        }
        if (this.mSketchView.getUndoneCount() > 0) {
            AlphaManager.setAlpha(this.redo, 1.0f);
        } else {
            AlphaManager.setAlpha(this.redo, 0.4f);
        }
    }

    private NotesMainActivity getMainActivity() {
        return (NotesMainActivity) getActivity();
    }
}
