package com.app.orsozoxi.GamesBeans;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class PuzzleStats {
    private float avg;
    private int best;
    private boolean newBest;
    private int plays;

    public PuzzleStats(int i, int i2, float f, boolean z) {
        this.plays = i;
        this.best = i2;
        this.avg = f;
        this.newBest = z;
    }

    public float getAvg() {
        return this.avg;
    }

    public int getBest() {
        return this.best;
    }

    public int getPlays() {
        return this.plays;
    }

    public boolean isNewBest() {
        return this.newBest;
    }
}
