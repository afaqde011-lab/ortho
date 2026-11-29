package com.google.android.material.transition;

import androidx.transition.Transition;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
abstract class TransitionListenerAdapter implements Transition.TransitionListener {
    TransitionListenerAdapter() {
    }

    public void onTransitionCancel(Transition transition) {
    }

    public void onTransitionEnd(Transition transition) {
    }

    public /* synthetic */ void onTransitionEnd(Transition transition, boolean z) {
        Transition.TransitionListener.-CC.$default$onTransitionEnd(this, transition, z);
    }

    public void onTransitionPause(Transition transition) {
    }

    public void onTransitionResume(Transition transition) {
    }

    public void onTransitionStart(Transition transition) {
    }

    public /* synthetic */ void onTransitionStart(Transition transition, boolean z) {
        Transition.TransitionListener.-CC.$default$onTransitionStart(this, transition, z);
    }
}
