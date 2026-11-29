package it.orsozoxi.android.orsonotes.widget;

import android.app.Application;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.os.Bundle;
import android.text.Spanned;
import android.widget.RemoteViews;
import android.widget.RemoteViewsService;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.LogDelegate;
import it.orsozoxi.android.orsonotes.models.Note;
import it.orsozoxi.android.orsonotes.utils.BitmapHelper;
import it.orsozoxi.android.orsonotes.utils.Constants;
import it.orsozoxi.android.orsonotes.utils.Navigation;
import it.orsozoxi.android.orsonotes.utils.TextHelper;
import java.util.List;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class ListRemoteViewsFactory implements RemoteViewsService.RemoteViewsFactory {
    private static boolean showThumbnails = true;
    private static boolean showTimestamps = true;
    private OrsoNotes app;
    private int appWidgetId;
    private int navigation;
    private List<Note> notes;
    private final int WIDTH = 80;
    private final int HEIGHT = 80;

    /* JADX WARN: Multi-variable type inference failed */
    public ListRemoteViewsFactory(Application application, Intent intent) {
        this.app = (OrsoNotes) application;
        this.appWidgetId = intent.getIntExtra("appWidgetId", 0);
    }

    private void color(Note note, RemoteViews remoteViews) {
        String string = this.app.getSharedPreferences(Constants.PREFS_NAME, 4).getString("settings_colors_widget", "strip");
        if (string.equals("disabled")) {
            return;
        }
        remoteViews.setInt(R.id.tag_marker, "setBackgroundColor", Color.parseColor("#00000000"));
        if (note.getCategory() == null || note.getCategory().getColor() == null) {
            remoteViews.setInt(R.id.tag_marker, "setBackgroundColor", 0);
        } else if (string.equals("list")) {
            remoteViews.setInt(R.id.card_layout, "setBackgroundColor", Integer.parseInt(note.getCategory().getColor()));
        } else {
            remoteViews.setInt(R.id.tag_marker, "setBackgroundColor", Integer.parseInt(note.getCategory().getColor()));
        }
    }

    static void updateConfiguration(Context context, int i, String str, boolean z, boolean z2) {
        LogDelegate.d("Widget configuration updated");
        context.getSharedPreferences(Constants.PREFS_NAME, 4).edit().putString("widget_" + i, str).apply();
        showThumbnails = z;
        showTimestamps = z2;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public int getCount() {
        return this.notes.size();
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public long getItemId(int i) {
        return i;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public RemoteViews getLoadingView() {
        return null;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public RemoteViews getViewAt(int i) {
        RemoteViews remoteViews = new RemoteViews(this.app.getPackageName(), R.layout.note_layout_widget);
        Note note = this.notes.get(i);
        Spanned[] titleAndContent = TextHelper.parseTitleAndContent(this.app, note);
        remoteViews.setTextViewText(R.id.note_title, titleAndContent[0]);
        remoteViews.setTextViewText(R.id.note_content, titleAndContent[1]);
        color(note, remoteViews);
        if (note.isLocked().booleanValue() || !showThumbnails || note.getAttachmentsList().isEmpty()) {
            remoteViews.setInt(R.id.attachmentThumbnail, "setVisibility", 8);
        } else {
            remoteViews.setBitmap(R.id.attachmentThumbnail, "setImageBitmap", BitmapHelper.getBitmapFromAttachment(this.app, note.getAttachmentsList().get(0), 80, 80));
            remoteViews.setInt(R.id.attachmentThumbnail, "setVisibility", 0);
        }
        if (showTimestamps) {
            remoteViews.setTextViewText(R.id.note_date, TextHelper.getDateText(this.app, note, this.navigation));
        } else {
            remoteViews.setTextViewText(R.id.note_date, "");
        }
        Bundle bundle = new Bundle();
        bundle.putParcelable("note", note);
        Intent intent = new Intent();
        intent.putExtras(bundle);
        remoteViews.setOnClickFillInIntent(R.id.root, intent);
        return remoteViews;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public int getViewTypeCount() {
        return 1;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public boolean hasStableIds() {
        return false;
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public void onCreate() {
        LogDelegate.d("Created widget " + this.appWidgetId);
        this.notes = DbHelper.getInstance().getNotes(this.app.getSharedPreferences(Constants.PREFS_NAME, 4).getString("widget_" + this.appWidgetId, ""), true);
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public void onDataSetChanged() {
        LogDelegate.d("onDataSetChanged widget " + this.appWidgetId);
        this.navigation = Navigation.getNavigation();
        this.notes = DbHelper.getInstance().getNotes(this.app.getSharedPreferences(Constants.PREFS_NAME, 4).getString("widget_" + this.appWidgetId, ""), true);
    }

    @Override // android.widget.RemoteViewsService.RemoteViewsFactory
    public void onDestroy() {
        this.app.getSharedPreferences(Constants.PREFS_NAME, 4).edit().remove("widget_" + this.appWidgetId).apply();
    }
}
