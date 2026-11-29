package it.orsozoxi.android.orsonotes.widget;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.SparseArray;
import android.widget.RemoteViews;
import it.orsozoxi.android.orsonotes.NotesMainActivity;
import it.orsozoxi.android.orsonotes.R;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class ListWidgetProvider extends WidgetProvider {
    @Override // it.orsozoxi.android.orsonotes.widget.WidgetProvider
    protected RemoteViews getRemoteViews(Context context, int i, boolean z, boolean z2, SparseArray<PendingIntent> sparseArray) {
        if (z) {
            RemoteViews remoteViews = new RemoteViews(context.getPackageName(), R.layout.widget_layout_small);
            int i2 = R.id.list;
            remoteViews.setOnClickPendingIntent(i2, sparseArray.get(i2));
            return remoteViews;
        }
        if (z2) {
            RemoteViews remoteViews2 = new RemoteViews(context.getPackageName(), R.layout.widget_layout);
            int i3 = R.id.add;
            remoteViews2.setOnClickPendingIntent(i3, sparseArray.get(i3));
            int i4 = R.id.list;
            remoteViews2.setOnClickPendingIntent(i4, sparseArray.get(i4));
            return remoteViews2;
        }
        RemoteViews remoteViews3 = new RemoteViews(context.getPackageName(), R.layout.widget_layout_list);
        int i5 = R.id.add;
        remoteViews3.setOnClickPendingIntent(i5, sparseArray.get(i5));
        int i6 = R.id.list;
        remoteViews3.setOnClickPendingIntent(i6, sparseArray.get(i6));
        Intent intent = new Intent(context, (Class<?>) ListWidgetService.class);
        intent.putExtra("appWidgetId", i);
        intent.setData(Uri.parse(intent.toUri(1)));
        remoteViews3.setRemoteAdapter(R.id.widget_list, intent);
        Intent intent2 = new Intent(context, (Class<?>) NotesMainActivity.class);
        intent2.setAction("action_widget");
        remoteViews3.setPendingIntentTemplate(R.id.widget_list, PendingIntent.getActivity(context, 0, intent2, 201326592));
        return remoteViews3;
    }
}
