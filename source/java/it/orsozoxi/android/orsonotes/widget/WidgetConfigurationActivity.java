package it.orsozoxi.android.orsonotes.widget;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.RadioGroup;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.models.Category;
import it.orsozoxi.android.orsonotes.models.adapters.CategoryBaseAdapter;
import java.util.ArrayList;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class WidgetConfigurationActivity extends Activity {
    private Spinner categorySpinner;
    private int mAppWidgetId = 0;
    private RadioGroup mRadioGroup;
    private String sqlCondition;

    /* JADX INFO: renamed from: lambda$onCreate$0$it-orsozoxi-android-orsonotes-widget-WidgetConfigurationActivity, reason: not valid java name */
    /* synthetic */ void m173xa02ac4a7(RadioGroup radioGroup, int i) {
        if (i == R.id.widget_config_notes) {
            this.categorySpinner.setEnabled(false);
        } else {
            if (i == R.id.widget_config_categories) {
                this.categorySpinner.setEnabled(true);
                return;
            }
            LogDelegate.e("Wrong element chosen: " + i);
        }
    }

    /* JADX INFO: renamed from: lambda$onCreate$1$it-orsozoxi-android-orsonotes-widget-WidgetConfigurationActivity, reason: not valid java name */
    /* synthetic */ void m174xa5a4cc6(View view) {
        if (this.mRadioGroup.getCheckedRadioButtonId() == R.id.widget_config_notes) {
            this.sqlCondition = " WHERE archived IS NOT 1 AND trashed IS NOT 1 ";
        } else {
            this.sqlCondition = " WHERE notes.category_id = " + ((Category) this.categorySpinner.getSelectedItem()).getId() + " AND archived IS NOT 1 AND trashed IS NOT 1";
        }
        ListRemoteViewsFactory.updateConfiguration(getApplicationContext(), this.mAppWidgetId, this.sqlCondition, ((CheckBox) findViewById(R.id.show_thumbnails)).isChecked(), ((CheckBox) findViewById(R.id.show_timestamps)).isChecked());
        Intent intent = new Intent();
        intent.putExtra("appWidgetId", this.mAppWidgetId);
        setResult(-1, intent);
        finish();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setResult(0);
        setContentView(R.layout.activity_widget_configuration);
        RadioGroup radioGroup = (RadioGroup) findViewById(R.id.widget_config_radiogroup);
        this.mRadioGroup = radioGroup;
        radioGroup.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: it.orsozoxi.android.orsonotes.widget.WidgetConfigurationActivity$$ExternalSyntheticLambda0
            @Override // android.widget.RadioGroup.OnCheckedChangeListener
            public final void onCheckedChanged(RadioGroup radioGroup2, int i) {
                this.f$0.m173xa02ac4a7(radioGroup2, i);
            }
        });
        Spinner spinner = (Spinner) findViewById(R.id.widget_config_spinner);
        this.categorySpinner = spinner;
        spinner.setEnabled(false);
        ArrayList<Category> categories = DbHelper.getInstance().getCategories();
        this.categorySpinner.setAdapter((SpinnerAdapter) new CategoryBaseAdapter(this, categories));
        ((Button) findViewById(R.id.widget_config_confirm)).setOnClickListener(new View.OnClickListener() { // from class: it.orsozoxi.android.orsonotes.widget.WidgetConfigurationActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m174xa5a4cc6(view);
            }
        });
        if (categories.size() == 0) {
            this.mRadioGroup.setVisibility(8);
            this.categorySpinner.setVisibility(8);
        }
        Bundle extras = getIntent().getExtras();
        if (extras != null) {
            this.mAppWidgetId = extras.getInt("appWidgetId", 0);
        }
        if (this.mAppWidgetId == 0) {
            finish();
        }
    }
}
