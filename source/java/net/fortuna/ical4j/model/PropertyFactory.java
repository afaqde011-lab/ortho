package net.fortuna.ical4j.model;

import java.io.IOException;
import java.io.Serializable;
import java.net.URISyntaxException;
import java.text.ParseException;
import net.fortuna.ical4j.model.Property;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface PropertyFactory<T extends Property> extends Serializable {
    T createProperty();

    T createProperty(ParameterList parameterList, String str) throws URISyntaxException, IOException, ParseException;

    boolean supports(String str);
}
