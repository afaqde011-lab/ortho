package com.app.orsozoxi.Views;

import android.widget.Button;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class MenuDateView {
    private Button menuButton;
    private UKHorizontalScrollView menuView;

    public MenuDateView(UKHorizontalScrollView uKHorizontalScrollView, Button button) {
        this.menuButton = button;
        this.menuView = uKHorizontalScrollView;
    }

    public Button getMenuButton() {
        return this.menuButton;
    }

    public UKHorizontalScrollView getMenuView() {
        return this.menuView;
    }

    public void setMenuButton(Button button) {
        this.menuButton = button;
    }

    public void setMenuView(UKHorizontalScrollView uKHorizontalScrollView) {
        this.menuView = uKHorizontalScrollView;
    }
}
