package com.neopixl.pixlui.intern;

import android.text.method.PasswordTransformationMethod;
import android.view.View;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class CustomPasswordTransformationMethod extends PasswordTransformationMethod {

    private class CustomPasswordCharSequence implements CharSequence {
        private CharSequence mSource;

        public CustomPasswordCharSequence(CharSequence charSequence) {
            setSource(charSequence);
        }

        private CharSequence getSource() {
            return this.mSource;
        }

        private void setSource(CharSequence charSequence) {
            this.mSource = charSequence;
        }

        @Override // java.lang.CharSequence
        public char charAt(int i) {
            return '*';
        }

        @Override // java.lang.CharSequence
        public int length() {
            return getSource().length();
        }

        @Override // java.lang.CharSequence
        public CharSequence subSequence(int i, int i2) {
            return getSource().subSequence(i, i2);
        }
    }

    @Override // android.text.method.PasswordTransformationMethod, android.text.method.TransformationMethod
    public CharSequence getTransformation(CharSequence charSequence, View view) {
        return new CustomPasswordCharSequence(charSequence);
    }
}
