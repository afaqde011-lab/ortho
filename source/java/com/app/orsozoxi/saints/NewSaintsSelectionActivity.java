package com.app.orsozoxi.saints;

import android.os.Bundle;
import android.view.View;
import android.widget.HorizontalScrollView;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.app.orsozoxi.BaseActivity;
import com.app.orsozoxi.R;
import java.util.ArrayList;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class NewSaintsSelectionActivity extends BaseActivity {
    private HorizontalScrollView headerScroll;
    private RecyclerView recyclerView;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX INFO: renamed from: lambda$onCreate$0$com-app-orsozoxi-saints-NewSaintsSelectionActivity, reason: not valid java name */
    /* synthetic */ void m1648x4986d0b4(ArrayList arrayList, View view) {
        SaintsHelper.saveFavoriteSaints(this, arrayList);
        finish();
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_new_saints_selection);
        this.recyclerView = (RecyclerView) findViewById(R.id.mainRecycler);
        this.headerScroll = (HorizontalScrollView) findViewById(R.id.headerScroll);
        final ArrayList<SaintsCurrentSelections> saintsSheetAndReturnSaintsSelectionsList = SaintsHelper.readSaintsSheetAndReturnSaintsSelectionsList(this, "psalmodySanawy/Saints_Doxology.xls");
        this.recyclerView.setItemViewCacheSize(saintsSheetAndReturnSaintsSelectionsList.size());
        this.recyclerView.setHasFixedSize(true);
        this.recyclerView.setLayoutManager(new LinearLayoutManager(this));
        ScrollSyncManager scrollSyncManager = new ScrollSyncManager();
        scrollSyncManager.registerScrollView(this.headerScroll);
        this.recyclerView.setAdapter(new SaintsSelectionAdapter(saintsSheetAndReturnSaintsSelectionsList, scrollSyncManager));
        findViewById(R.id.btn_add).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.saints.NewSaintsSelectionActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                this.f$0.m1648x4986d0b4(saintsSheetAndReturnSaintsSelectionsList, view);
            }
        });
    }
}
