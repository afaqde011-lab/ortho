package net.fortuna.ical4j.util;

import java.io.UnsupportedEncodingException;
import kotlin.io.path.PathTreeWalk$;
import net.fortuna.ical4j.model.parameter.Encoding;
import org.apache.commons.codec.BinaryEncoder;
import org.apache.commons.codec.StringEncoder;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class EncoderFactory {
    public static final String KEY_FACTORY_CLASS = "net.fortuna.ical4j.factory.encoder";
    private static EncoderFactory instance = (EncoderFactory) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getObjectProperty(KEY_FACTORY_CLASS), new DefaultEncoderFactory());

    public static EncoderFactory getInstance() {
        return instance;
    }

    public abstract BinaryEncoder createBinaryEncoder(Encoding encoding) throws UnsupportedEncodingException;

    public abstract StringEncoder createStringEncoder(Encoding encoding) throws UnsupportedEncodingException;
}
