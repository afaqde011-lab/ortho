package it.orsozoxi.android.orsonotes.utils;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.content.pm.ShortcutManager;
import android.graphics.drawable.Icon;
import android.os.Build;
import com.app.orsozoxi.Alarm.Alarm$$ExternalSyntheticApiModelOutline0;
import it.orsozoxi.android.orsonotes.NotesMainActivity;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.date.DateHelper;
import it.orsozoxi.android.orsonotes.models.Note;

/* JADX INFO: loaded from: classes5.dex */
public abstract class ShortcutHelper {
    public static void addShortcut(Context context, Note note) {
        String title = note.getTitle().length() > 0 ? note.getTitle() : DateHelper.getFormattedDate(note.getCreation(), OrsoNotes.getSharedPreferences().getBoolean("settings_prettified_dates", true));
        if (Build.VERSION.SDK_INT < 26) {
            Intent intent = new Intent(context, (Class<?>) NotesMainActivity.class);
            intent.putExtra(DbHelper.KEY_ATTACHMENT_NOTE_ID, note.get_id());
            intent.setAction("action_shortcut");
            Intent intent2 = new Intent();
            intent2.putExtra("android.intent.extra.shortcut.INTENT", intent);
            intent2.putExtra("android.intent.extra.shortcut.NAME", title);
            intent2.putExtra("android.intent.extra.shortcut.ICON_RESOURCE", Intent.ShortcutIconResource.fromContext(context, R.drawable.ic_logo));
            intent2.setAction("com.android.launcher.action.INSTALL_SHORTCUT");
            context.sendBroadcast(intent2);
            return;
        }
        ShortcutManager shortcutManagerM = Alarm$$ExternalSyntheticApiModelOutline0.m(context.getSystemService(Alarm$$ExternalSyntheticApiModelOutline0.m()));
        if (shortcutManagerM.isRequestPinShortcutSupported()) {
            Intent intent3 = new Intent(context.getApplicationContext(), context.getClass());
            intent3.setAction("android.intent.action.MAIN");
            ShortcutInfo shortcutInfoBuild = Alarm$$ExternalSyntheticApiModelOutline0.m(context, "pinned-shortcut").setIcon(Icon.createWithResource(context, R.drawable.ic_logo)).setIntent(intent3).setShortLabel(title).build();
            shortcutManagerM.requestPinShortcut(shortcutInfoBuild, PendingIntent.getBroadcast(context, 0, shortcutManagerM.createShortcutResultIntent(shortcutInfoBuild), 0).getIntentSender());
        }
    }

    public static void removeshortCut(Context context, Note note) {
        Intent intent = new Intent(context, (Class<?>) NotesMainActivity.class);
        intent.putExtra(DbHelper.KEY_ATTACHMENT_NOTE_ID, note.get_id());
        intent.setAction("action_shortcut");
        Intent intent2 = new Intent();
        intent2.putExtra("android.intent.extra.shortcut.INTENT", intent);
        intent2.putExtra("android.intent.extra.shortcut.NAME", note.getTitle().length() > 0 ? note.getTitle() : DateHelper.getFormattedDate(note.getCreation(), OrsoNotes.getSharedPreferences().getBoolean("settings_prettified_dates", true)));
        intent2.setAction("com.android.launcher.action.UNINSTALL_SHORTCUT");
        context.sendBroadcast(intent2);
    }
}
