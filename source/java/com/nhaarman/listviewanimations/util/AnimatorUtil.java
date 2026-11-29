package com.nhaarman.listviewanimations.util;

import com.nineoldandroids.animation.Animator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class AnimatorUtil {
    private AnimatorUtil() {
    }

    public static Animator[] concatAnimators(Animator[] animatorArr, Animator[] animatorArr2, Animator animator) {
        int length = animatorArr.length + animatorArr2.length;
        Animator[] animatorArr3 = new Animator[length + 1];
        int i = 0;
        while (i < animatorArr.length) {
            animatorArr3[i] = animatorArr[i];
            i++;
        }
        for (Animator animator2 : animatorArr2) {
            animatorArr3[i] = animator2;
            i++;
        }
        animatorArr3[length] = animator;
        return animatorArr3;
    }
}
