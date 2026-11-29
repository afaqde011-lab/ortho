package com.app.orsozoxi;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.GestureDetector;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ExpandableListView;
import android.widget.RadioGroup;
import android.widget.TextView;
import androidx.core.app.NotificationCompat;
import com.app.orsozoxi.Adapters.ExpandableListAdapter;
import com.app.orsozoxi.Others.AlertDialogManager;
import com.app.orsozoxi.Others.ConnectionDetector;
import com.app.orsozoxi.Others.checksim;
import com.navdrawer.SimpleSideDrawer;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class SendEmailActivityOptions extends BaseActivity {
    Button buttonSend;
    private GestureDetector gestureDetector;
    EditText textMessage;
    EditText textSubject;
    EditText textTo;
    String type;

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.app.orsozoxi.BaseActivity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.raselnamainoptions);
        TextView textView = (TextView) findViewById(R.id.tv_header_title);
        getWindow().addFlags(128);
        new checksim();
        getWindow().setBackgroundDrawableResource(R.drawable.background);
        Intent intent = getIntent();
        intent.getStringExtra(NotificationCompat.CATEGORY_EMAIL);
        this.type = "report@orsozoxi.net";
        textView.setText(intent.getStringExtra("preact"));
        Button button = (Button) findViewById(R.id.btn_slide);
        final SimpleSideDrawer simpleSideDrawer = new SimpleSideDrawer(this);
        simpleSideDrawer.setLeftBehindContentView(R.layout.left_menu_ex);
        button.setVisibility(0);
        Slider.prepareListData(this);
        ((ExpandableListView) findViewById(R.id.lvExp)).setAdapter(new ExpandableListAdapter(this, this, Slider.listDataHeader, Slider.listDataChild));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.SendEmailActivityOptions.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                simpleSideDrawer.toggleLeftDrawer();
            }
        });
        ((RadioGroup) findViewById(R.id.radioGroup1)).setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.app.orsozoxi.SendEmailActivityOptions.2
            @Override // android.widget.RadioGroup.OnCheckedChangeListener
            public void onCheckedChanged(RadioGroup radioGroup, int i) {
                if (i == 2131297170) {
                    SendEmailActivityOptions.this.type = "report@orsozoxi.net";
                    return;
                }
                if (i == 2131297171) {
                    SendEmailActivityOptions.this.type = "suggest@orsozoxi.net";
                } else if (i == 2131297168) {
                    SendEmailActivityOptions.this.type = "ask@orsozoxi.net";
                } else {
                    SendEmailActivityOptions.this.type = "pray@orsozoxi.net";
                }
            }
        });
        this.buttonSend = (Button) findViewById(R.id.buttonSend);
        this.textSubject = (EditText) findViewById(R.id.editTextSubject);
        this.textMessage = (EditText) findViewById(R.id.editTextMessage);
        this.buttonSend.setOnClickListener(new View.OnClickListener() { // from class: com.app.orsozoxi.SendEmailActivityOptions.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String str = SendEmailActivityOptions.this.type;
                String string = SendEmailActivityOptions.this.textSubject.getText().toString();
                String string2 = SendEmailActivityOptions.this.textMessage.getText().toString();
                Intent intent2 = new Intent("android.intent.action.SEND");
                intent2.putExtra("android.intent.extra.EMAIL", new String[]{str});
                intent2.putExtra("android.intent.extra.SUBJECT", string);
                intent2.putExtra("android.intent.extra.TEXT", string2);
                intent2.setType("message/rfc822");
                Boolean.valueOf(false);
                boolean zIsConnectingToInternet = new ConnectionDetector(SendEmailActivityOptions.this.getApplicationContext()).isConnectingToInternet();
                Boolean.valueOf(zIsConnectingToInternet).getClass();
                if (zIsConnectingToInternet) {
                    SendEmailActivityOptions.this.startActivity(Intent.createChooser(intent2, "Choose an Email client :"));
                    SendEmailActivityOptions.this.finish();
                } else {
                    new AlertDialogManager().showAlertDialog(SendEmailActivityOptions.this, "No Internet Connection", "You don't have internet connection.", false);
                    SendEmailActivityOptions.this.startActivity(new Intent((Context) SendEmailActivityOptions.this, (Class<?>) MainActivity.class));
                }
            }
        });
    }
}
