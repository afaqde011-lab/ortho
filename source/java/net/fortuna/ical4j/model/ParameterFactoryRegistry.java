package net.fortuna.ical4j.model;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
@Deprecated
public final class ParameterFactoryRegistry extends ParameterFactoryImpl {
    private static final long serialVersionUID = -3372324894953715583L;

    public void register(String str, ParameterFactory parameterFactory) {
        registerExtendedFactory(str, parameterFactory);
    }
}
