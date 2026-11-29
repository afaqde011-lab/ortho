package net.fortuna.ical4j.model;

/* JADX INFO: loaded from: classes6.dex */
@Deprecated
public final class PropertyFactoryRegistry extends PropertyFactoryImpl {
    private static final long serialVersionUID = 3924903719847189199L;

    public void register(String str, PropertyFactory propertyFactory) {
        registerExtendedFactory(str, propertyFactory);
    }
}
