package net.fortuna.ical4j.model;

import java.io.Serializable;
import java.net.URISyntaxException;
import net.fortuna.ical4j.model.Parameter;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public interface ParameterFactory<T extends Parameter> extends Serializable {
    T createParameter(String str) throws URISyntaxException;

    boolean supports(String str);
}
