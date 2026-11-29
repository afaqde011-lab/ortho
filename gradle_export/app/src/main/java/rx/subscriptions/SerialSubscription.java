package rx.subscriptions;

import androidx.concurrent.futures.AbstractResolvableFuture$SafeAtomicHelper$$ExternalSyntheticBackportWithForwarding0;
import com.facebook.internal.ServerProtocol;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import rx.Subscription;

/* JADX INFO: loaded from: classes6.dex */
public final class SerialSubscription implements Subscription {
    static final AtomicReferenceFieldUpdater<SerialSubscription, State> STATE_UPDATER = AtomicReferenceFieldUpdater.newUpdater(SerialSubscription.class, State.class, ServerProtocol.DIALOG_PARAM_STATE);
    volatile State state = new State(false, Subscriptions.empty());

    private static final class State {
        final boolean isUnsubscribed;
        final Subscription subscription;

        State(boolean z, Subscription subscription) {
            this.isUnsubscribed = z;
            this.subscription = subscription;
        }

        State unsubscribe() {
            return new State(true, this.subscription);
        }

        State set(Subscription subscription) {
            return new State(this.isUnsubscribed, subscription);
        }
    }

    @Override // rx.Subscription
    public boolean isUnsubscribed() {
        return this.state.isUnsubscribed;
    }

    @Override // rx.Subscription
    public void unsubscribe() {
        State state;
        do {
            state = this.state;
            if (state.isUnsubscribed) {
                return;
            }
        } while (!AbstractResolvableFuture$SafeAtomicHelper$$ExternalSyntheticBackportWithForwarding0.m(STATE_UPDATER, this, state, state.unsubscribe()));
        state.subscription.unsubscribe();
    }

    public void set(Subscription subscription) {
        State state;
        if (subscription == null) {
            throw new IllegalArgumentException("Subscription can not be null");
        }
        do {
            state = this.state;
            if (state.isUnsubscribed) {
                subscription.unsubscribe();
                return;
            }
        } while (!AbstractResolvableFuture$SafeAtomicHelper$$ExternalSyntheticBackportWithForwarding0.m(STATE_UPDATER, this, state, state.set(subscription)));
        state.subscription.unsubscribe();
    }

    public Subscription get() {
        return this.state.subscription;
    }
}
