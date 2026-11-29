package it.orsozoxi.android.orsonotes;

import android.content.SharedPreferences;
import android.graphics.PorterDuff;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import androidx.appcompat.app.AppCompatActivity;
import com.afollestad.materialdialogs.DialogAction;
import com.afollestad.materialdialogs.MaterialDialog;
import com.afollestad.materialdialogs.color.ColorChooserDialog;
import de.greenrobot.event.EventBus;
import it.feio.android.simplegallery.util.BitmapUtils;
import it.orsozoxi.android.orsonotes.async.bus.CategoriesUpdatedEvent;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.models.Category;
import java.util.Calendar;
import java.util.Random;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class CategoryActivity extends AppCompatActivity implements ColorChooserDialog.ColorCallback {
    Category category;
    ImageView colorChooser;
    Button deleteBtn;
    EditText description;
    Button saveBtn;
    private int selectedColor;
    EditText title;

    /* JADX WARN: Multi-variable type inference failed */
    private int getRandomPaletteColor() {
        int[] intArray = getResources().getIntArray(R.array.material_colors);
        return intArray[new Random().nextInt(intArray.length)];
    }

    private void populateViews() {
        this.title.setText(this.category.getName());
        this.description.setText(this.category.getDescription());
        String color = this.category.getColor();
        if (color != null && color.length() > 0) {
            this.colorChooser.getDrawable().mutate().setColorFilter(Integer.parseInt(color), PorterDuff.Mode.SRC_ATOP);
        }
        this.deleteBtn.setVisibility(TextUtils.isEmpty(this.category.getName()) ? 4 : 0);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void deleteCategory() {
        new MaterialDialog.Builder(this).title(R.string.delete_unused_category_confirmation).content(R.string.delete_category_confirmation).positiveText(R.string.confirm).positiveColorRes(R.color.colorAccent).onPositive(new MaterialDialog.SingleButtonCallback() { // from class: it.orsozoxi.android.orsonotes.CategoryActivity$$ExternalSyntheticLambda3
            public final void onClick(MaterialDialog materialDialog, DialogAction dialogAction) {
                this.f$0.m77xb17de7ab(materialDialog, dialogAction);
            }
        }).build().show();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: lambda$deleteCategory$3$it-orsozoxi-android-orsonotes-CategoryActivity, reason: not valid java name */
    /* synthetic */ void m77xb17de7ab(MaterialDialog materialDialog, DialogAction dialogAction) {
        SharedPreferences sharedPreferences = getSharedPreferences("OrsoNotes", 4);
        String str = getResources().getStringArray(R.array.navigation_list_codes)[0];
        if (String.valueOf(this.category.getId()).equals(sharedPreferences.getString("navigation", str))) {
            sharedPreferences.edit().putString("navigation", str).apply();
        }
        DbHelper.getInstance().deleteCategory(this.category);
        EventBus.getDefault().post(new CategoriesUpdatedEvent());
        BaseActivity.notifyAppWidgets(OrsoNotes.getAppContext());
        setResult(1);
        finish();
    }

    /* JADX INFO: renamed from: lambda$onCreate$0$it-orsozoxi-android-orsonotes-CategoryActivity, reason: not valid java name */
    /* synthetic */ void m78lambda$onCreate$0$itorsozoxiandroidorsonotesCategoryActivity(View view) {
        showColorChooserCustomColors();
    }

    /* JADX INFO: renamed from: lambda$onCreate$1$it-orsozoxi-android-orsonotes-CategoryActivity, reason: not valid java name */
    /* synthetic */ void m79lambda$onCreate$1$itorsozoxiandroidorsonotesCategoryActivity(View view) {
        saveCategory();
    }

    /* JADX INFO: renamed from: lambda$onCreate$2$it-orsozoxi-android-orsonotes-CategoryActivity, reason: not valid java name */
    /* synthetic */ void m80lambda$onCreate$2$itorsozoxiandroidorsonotesCategoryActivity(View view) {
        deleteCategory();
    }

    public void onColorChooserDismissed(ColorChooserDialog colorChooserDialog) {
    }

    public void onColorSelection(ColorChooserDialog colorChooserDialog, int i) {
        BitmapUtils.changeImageViewDrawableColor(this.colorChooser, i);
        this.selectedColor = i;
    }

    /* JADX WARN: Multi-variable type inference failed */
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_category);
        this.title = (EditText) findViewById(R.id.category_title);
        this.description = (EditText) findViewById(R.id.category_description);
        this.deleteBtn = (Button) findViewById(R.id.delete);
        this.saveBtn = (Button) findViewById(R.id.save);
        ImageView imageView = (ImageView) findViewById(R.id.color_chooser);
        this.colorChooser = imageView;
        imageView.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.CategoryActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m78lambda$onCreate$0$itorsozoxiandroidorsonotesCategoryActivity(view);
            }
        });
        this.saveBtn.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.CategoryActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m79lambda$onCreate$1$itorsozoxiandroidorsonotesCategoryActivity(view);
            }
        });
        this.deleteBtn.setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.CategoryActivity$$ExternalSyntheticLambda2
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m80lambda$onCreate$2$itorsozoxiandroidorsonotesCategoryActivity(view);
            }
        });
        Category category = (Category) getIntent().getParcelableExtra("category");
        this.category = category;
        if (category == null) {
            LogDelegate.d("Adding new category");
            Category category2 = new Category();
            this.category = category2;
            category2.setColor(String.valueOf(getRandomPaletteColor()));
        } else {
            LogDelegate.d("Editing category " + this.category.getName());
        }
        this.selectedColor = Integer.parseInt(this.category.getColor());
        populateViews();
    }

    public void onPointerCaptureChanged(boolean z) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void saveCategory() {
        if (this.title.getText().toString().length() == 0) {
            this.title.setError(getString(R.string.category_missing_title));
            return;
        }
        this.category.setId(Long.valueOf(this.category.getId() != null ? this.category.getId().longValue() : Calendar.getInstance().getTimeInMillis()));
        this.category.setName(this.title.getText().toString());
        this.category.setDescription(this.description.getText().toString());
        if (this.selectedColor != 0 || this.category.getColor() == null) {
            this.category.setColor(String.valueOf(this.selectedColor));
        }
        this.category = DbHelper.getInstance().updateCategory(this.category);
        getIntent().putExtra("category", this.category);
        setResult(-1, getIntent());
        finish();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void showColorChooserCustomColors() {
        new ColorChooserDialog.Builder(this, R.string.colors).dynamicButtonColor(false).preselect(this.selectedColor).show(this);
    }
}
