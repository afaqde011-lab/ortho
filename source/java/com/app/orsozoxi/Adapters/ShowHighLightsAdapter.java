package com.app.orsozoxi.Adapters;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.core.view.ViewCompat;
import com.app.orsozoxi.Beans.WhiteBackgroundActivition;
import com.app.orsozoxi.Others.SavePrefs;
import com.app.orsozoxi.Others.checksim;
import java.util.ArrayList;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class ShowHighLightsAdapter extends ArrayAdapter<String> {
    private Context context;
    private LayoutInflater inflater;
    private int resource;
    private ArrayList<String> searchResultBeans;

    public ShowHighLightsAdapter(Context context, int i, ArrayList<String> arrayList) {
        super(context, i, arrayList);
        this.resource = i;
        this.inflater = LayoutInflater.from(context);
        this.context = context;
        this.searchResultBeans = arrayList;
    }

    @Override // android.widget.ArrayAdapter, android.widget.Adapter
    public View getView(int i, View view, ViewGroup viewGroup) {
        RelativeLayout relativeLayout = (RelativeLayout) this.inflater.inflate(this.resource, (ViewGroup) null);
        String item = getItem(i);
        checksim checksimVar = new checksim();
        TextView textView = (TextView) relativeLayout.findViewById(2131297428);
        textView.setTextSize(Float.valueOf(checksimVar.checkfontsize(this.context)).floatValue());
        textView.setText(item);
        WhiteBackgroundActivition whiteBackgroundActivition = (WhiteBackgroundActivition) new SavePrefs(this.context, (Class<?>) WhiteBackgroundActivition.class).load();
        if (whiteBackgroundActivition == null) {
            textView.setTextColor(-1);
            return relativeLayout;
        }
        if (whiteBackgroundActivition.isWhiteBackground()) {
            textView.setTextColor(ViewCompat.MEASURED_STATE_MASK);
            return relativeLayout;
        }
        textView.setTextColor(-1);
        return relativeLayout;
    }
}
