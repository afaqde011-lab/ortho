package it.orsozoxi.android.orsonotes.widget;

import android.app.PendingIntent;
import android.content.Context;
import android.util.SparseArray;
import android.widget.RemoteViews;
import it.orsozoxi.android.orsonotes.R;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class SimpleWidgetProvider extends WidgetProvider {
    @Override // it.orsozoxi.android.orsonotes.widget.WidgetProvider
    protected RemoteViews getRemoteViews(Context context, int i, boolean z, boolean z2, SparseArray<PendingIntent> sparseArray) {
        if (z) {
            RemoteViews remoteViews = new RemoteViews(context.getPackageName(), R.layout.widget_layout_small);
            int i2 = R.id.list;
            remoteViews.setOnClickPendingIntent(i2, sparseArray.get(i2));
            return remoteViews;
        }
        RemoteViews remoteViews2 = new RemoteViews(context.getPackageName(), R.layout.widget_layout);
        int i3 = R.id.add;
        remoteViews2.setOnClickPendingIntent(i3, sparseArray.get(i3));
        int i4 = R.id.list;
        remoteViews2.setOnClickPendingIntent(i4, sparseArray.get(i4));
        return remoteViews2;
    }
}
