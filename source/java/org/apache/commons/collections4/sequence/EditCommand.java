package org.apache.commons.collections4.sequence;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class EditCommand<T> {
    private final T object;

    protected EditCommand(T t) {
        this.object = t;
    }

    public abstract void accept(CommandVisitor<T> commandVisitor);

    protected T getObject() {
        return this.object;
    }
}
