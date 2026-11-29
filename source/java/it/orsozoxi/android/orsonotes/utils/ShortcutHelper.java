package it.orsozoxi.android.orsonotes.utils;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.content.pm.ShortcutManager;
import android.graphics.drawable.Icon;
import android.os.Build;
import com.app.orsozoxi.Alarm.Alarm$;
import it.orsozoxi.android.orsonotes.NotesMainActivity;
import it.orsozoxi.android.orsonotes.OrsoNotes;
import it.orsozoxi.android.orsonotes.R;
import it.orsozoxi.android.orsonotes.db.DbHelper;
import it.orsozoxi.android.orsonotes.helpers.date.DateHelper;
import it.orsozoxi.android.orsonotes.models.Note;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class ShortcutHelper {
    public static void addShortcut(Context context, Note note) {
        String title = note.getTitle().length() > 0 ? note.getTitle() : DateHelper.getFormattedDate(note.getCreation(), OrsoNotes.getSharedPreferences().getBoolean("settings_prettified_dates", true));
        if (Build.VERSION.SDK_INT >= 26) {
            ShortcutManager shortcutManagerM = Alarm$.ExternalSyntheticApiModelOutline0.m(context.getSystemService(Alarm$.ExternalSyntheticApiModelOutline0.m()));
            if (Alarm$.ExternalSyntheticApiModelOutline0.m(shortcutManagerM)) {
                Intent intent = new Intent(context.getApplicationContext(), context.getClass());
                intent.setAction("android.intent.action.MAIN");
                ShortcutInfo shortcutInfoM = Alarm$.ExternalSyntheticApiModelOutline0.m(Alarm$.ExternalSyntheticApiModelOutline0.m(Alarm$.ExternalSyntheticApiModelOutline0.m(Alarm$.ExternalSyntheticApiModelOutline0.m(Alarm$.ExternalSyntheticApiModelOutline0.m(context, "pinned-shortcut"), Icon.createWithResource(context, R.drawable.ic_logo)), intent), title));
                Alarm$.ExternalSyntheticApiModelOutline0.m(shortcutManagerM, shortcutInfoM, PendingIntent.getBroadcast(context, 0, Alarm$.ExternalSyntheticApiModelOutline0.m(shortcutManagerM, shortcutInfoM), 0).getIntentSender());
                return;
            }
            return;
        }
        Intent intent2 = new Intent(context, (Class<?>) NotesMainActivity.class);
        intent2.putExtra(DbHelper.KEY_ATTACHMENT_NOTE_ID, note.get_id());
        intent2.setAction("action_shortcut");
        Intent intent3 = new Intent();
        intent3.putExtra("android.intent.extra.shortcut.INTENT", intent2);
        intent3.putExtra("android.intent.extra.shortcut.NAME", title);
        intent3.putExtra("android.intent.extra.shortcut.ICON_RESOURCE", Intent.ShortcutIconResource.fromContext(context, R.drawable.ic_logo));
        intent3.setAction("com.android.launcher.action.INSTALL_SHORTCUT");
        context.sendBroadcast(intent3);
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
