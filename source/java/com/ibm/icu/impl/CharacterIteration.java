package com.ibm.icu.impl;

import com.ibm.icu.lang.UCharacter;
import com.ibm.icu.text.UTF16;
import java.text.CharacterIterator;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class CharacterIteration {
    public static final int DONE32 = Integer.MAX_VALUE;

    private CharacterIteration() {
    }

    public static int current32(CharacterIterator characterIterator) {
        char cCurrent = characterIterator.current();
        if (cCurrent >= 55296) {
            if (UTF16.isLeadSurrogate(cCurrent)) {
                char next = characterIterator.next();
                characterIterator.previous();
                if (UTF16.isTrailSurrogate(next)) {
                    return ((cCurrent - 55296) << 10) + (next - UCharacter.MIN_LOW_SURROGATE) + 65536;
                }
            } else if (cCurrent == 65535 && characterIterator.getIndex() >= characterIterator.getEndIndex()) {
                return Integer.MAX_VALUE;
            }
        }
        return cCurrent;
    }

    public static int next32(CharacterIterator characterIterator) {
        char next;
        char cCurrent = characterIterator.current();
        if (cCurrent >= 55296 && cCurrent <= 56319 && ((next = characterIterator.next()) < 56320 || next > 57343)) {
            characterIterator.previous();
        }
        int next2 = characterIterator.next();
        if (next2 >= 55296) {
            next2 = nextTrail32(characterIterator, next2);
        }
        if (next2 >= 65536 && next2 != Integer.MAX_VALUE) {
            characterIterator.previous();
        }
        return next2;
    }

    public static int nextTrail32(CharacterIterator characterIterator, int i) {
        if (i == 65535 && characterIterator.getIndex() >= characterIterator.getEndIndex()) {
            return Integer.MAX_VALUE;
        }
        if (i <= 56319) {
            char next = characterIterator.next();
            if (UTF16.isTrailSurrogate(next)) {
                return ((i - 55296) << 10) + (next - UCharacter.MIN_LOW_SURROGATE) + 65536;
            }
            characterIterator.previous();
        }
        return i;
    }

    public static int previous32(CharacterIterator characterIterator) {
        if (characterIterator.getIndex() <= characterIterator.getBeginIndex()) {
            return Integer.MAX_VALUE;
        }
        char cPrevious = characterIterator.previous();
        if (UTF16.isTrailSurrogate(cPrevious) && characterIterator.getIndex() > characterIterator.getBeginIndex()) {
            char cPrevious2 = characterIterator.previous();
            if (UTF16.isLeadSurrogate(cPrevious2)) {
                return ((cPrevious2 - 55296) << 10) + (cPrevious - UCharacter.MIN_LOW_SURROGATE) + 65536;
            }
            characterIterator.next();
        }
        return cPrevious;
    }
}
