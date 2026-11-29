package com.app.orsozoxi;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.webkit.WebView;
import android.widget.Button;
import android.widget.ImageView;
import androidx.core.app.NotificationCompat;
import com.app.orsozoxi.Others.AlertDialogManager;
import com.app.orsozoxi.Others.ConnectionDetector;
import com.app.orsozoxi.Others.checksim;
import com.bumptech.glide.load.Key;
import com.google.android.gms.common.GoogleApiAvailability;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class MainActivityGCM extends BaseActivity {
    public static String email;
    public static String name;
    AlertDialogManager alert = new AlertDialogManager();
    ConnectionDetector cd;
    WebView lblMessage;

    public boolean isGooglePlayServicesAvailable(Activity activity) {
        return GoogleApiAvailability.getInstance().isGooglePlayServicesAvailable(activity) == 0;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_gcm);
        this.lblMessage = (WebView) findViewById(R.id.lblMessage);
        getWindow().addFlags(128);
        checksim checksimVar = new checksim();
        if (!Orsozoxi.isPlay_Store() && isGooglePlayServicesAvailable(this)) {
            Orsozoxi.activateFireBase(this);
        }
        ((Button) findViewById(R.id.next)).setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.MainActivityGCM.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivityGCM.this.startActivity(new Intent((Context) MainActivityGCM.this, (Class<?>) MainActivity.class));
                MainActivityGCM.this.finish();
            }
        });
        Intent intent = getIntent();
        ImageView imageView = (ImageView) findViewById(R.id.img_logo);
        name = intent.getStringExtra("name");
        email = intent.getStringExtra(NotificationCompat.CATEGORY_EMAIL);
        String stringExtra = intent.getStringExtra("image");
        if (!email.equals("22")) {
            getWindow().setBackgroundDrawableResource(R.drawable.background);
            return;
        }
        this.lblMessage.getSettings().setJavaScriptEnabled(true);
        this.lblMessage.setBackgroundColor(0);
        this.lblMessage.getSettings().setDefaultFontSize(Integer.valueOf(checksimVar.checkfontsize(this)).intValue());
        this.lblMessage.loadDataWithBaseURL("", "<html><head><style type=\"text/css\">body{color: #fff; }</style></head><body>" + name + "</body></html>", "text/html", Key.STRING_CHARSET_NAME, "");
        if (stringExtra.equals("https://www.orsozoxi.net/bprsms/images/bpr.jpg")) {
            getWindow().setBackgroundDrawableResource(R.drawable.saydna);
            imageView.setImageResource(R.drawable.saydnalogo);
        }
        if (stringExtra.equals("https://www.orsozoxi.net/gcmsms/images/orsozoxisms.jpg")) {
            getWindow().setBackgroundDrawableResource(R.drawable.orso);
            imageView.setImageResource(R.drawable.orsologo);
        }
        if (stringExtra.equals("https://www.orsozoxi.net/gcmnews/images/news.jpg")) {
            getWindow().setBackgroundDrawableResource(R.drawable.newsss);
            imageView.setImageResource(R.drawable.newsslogo);
        }
    }
}
