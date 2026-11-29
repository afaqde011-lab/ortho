package com.app.orsozoxi.saints;

import android.graphics.Color;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CheckBox;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import com.app.orsozoxi.R;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class SaintsSelectionAdapter extends RecyclerView.Adapter<ViewHolder> {
    private final List<SaintsCurrentSelections> items;
    private final ScrollSyncManager scrollManager;

    public static class ViewHolder extends RecyclerView.ViewHolder {
        CheckBox checkArbaNaqos;
        CheckBox checkZoxology;
        LinearLayout rowCell;
        HorizontalScrollView rowScroll;
        TextView rowTextView;

        public ViewHolder(View view) {
            super(view);
            this.rowTextView = (TextView) view.findViewById(R.id.rowTextView);
            this.checkZoxology = (CheckBox) view.findViewById(R.id.checkZoxology);
            this.checkArbaNaqos = (CheckBox) view.findViewById(R.id.checkArbaNaqos);
            this.rowScroll = (HorizontalScrollView) view.findViewById(R.id.rowScroll);
            this.rowCell = (LinearLayout) view.findViewById(R.id.rowCell);
        }
    }

    public SaintsSelectionAdapter(List<SaintsCurrentSelections> list, ScrollSyncManager scrollSyncManager) {
        this.items = list;
        this.scrollManager = scrollSyncManager;
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public int getItemCount() {
        return this.items.size();
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public void onBindViewHolder(final ViewHolder viewHolder, int i) {
        final SaintsCurrentSelections saintsCurrentSelections = this.items.get(i);
        if (i % 2 != 0) {
            viewHolder.rowCell.setBackgroundColor(Color.parseColor("#ffffff"));
        } else {
            viewHolder.rowCell.setBackgroundColor(Color.parseColor("#c5c4c4"));
        }
        viewHolder.rowTextView.setText(saintsCurrentSelections.getSaintName());
        viewHolder.checkZoxology.setChecked(saintsCurrentSelections.isZoxologyAdded());
        viewHolder.checkArbaNaqos.setChecked(saintsCurrentSelections.isArbaNaqosAdded());
        if (saintsCurrentSelections.isDefaultZoxology()) {
            viewHolder.checkZoxology.setChecked(true);
            viewHolder.checkZoxology.setEnabled(false);
            viewHolder.checkZoxology.setVisibility(0);
        } else {
            viewHolder.checkZoxology.setEnabled(true);
            viewHolder.checkZoxology.setVisibility(saintsCurrentSelections.isZoxologyAvailable() ? 0 : 8);
        }
        if (saintsCurrentSelections.isDefaultArbaNaqos()) {
            viewHolder.checkArbaNaqos.setEnabled(false);
            viewHolder.checkArbaNaqos.setChecked(true);
            viewHolder.checkArbaNaqos.setVisibility(0);
        } else {
            viewHolder.checkArbaNaqos.setEnabled(true);
            viewHolder.checkArbaNaqos.setVisibility(saintsCurrentSelections.isArbaNaqosAvailable() ? 0 : 8);
        }
        viewHolder.checkZoxology.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.saints.SaintsSelectionAdapter$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                saintsCurrentSelections.setZoxologyAdded(viewHolder.checkZoxology.isChecked());
            }
        });
        viewHolder.checkArbaNaqos.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.saints.SaintsSelectionAdapter$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                saintsCurrentSelections.setArbaNaqosAdded(viewHolder.checkArbaNaqos.isChecked());
            }
        });
        if (viewHolder.rowScroll.isInEditMode()) {
            return;
        }
        this.scrollManager.registerScrollView(viewHolder.rowScroll);
    }

    @Override // androidx.recyclerview.widget.RecyclerView.Adapter
    public ViewHolder onCreateViewHolder(ViewGroup viewGroup, int i) {
        return new ViewHolder(LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.row_new_saints_selection, viewGroup, false));
    }
}
