package net.fortuna.ical4j.util;

import java.io.UnsupportedEncodingException;
import kotlin.io.path.PathTreeWalk$;
import net.fortuna.ical4j.model.parameter.Encoding;
import org.apache.commons.codec.BinaryDecoder;
import org.apache.commons.codec.StringDecoder;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
public abstract class DecoderFactory {
    public static final String KEY_FACTORY_CLASS = "net.fortuna.ical4j.factory.decoder";
    private static DecoderFactory instance = (DecoderFactory) PathTreeWalk$.ExternalSyntheticApiModelOutline0.m(Configurator.getObjectProperty(KEY_FACTORY_CLASS), new DefaultDecoderFactory());

    public static DecoderFactory getInstance() {
        return instance;
    }

    public abstract BinaryDecoder createBinaryDecoder(Encoding encoding) throws UnsupportedEncodingException;

    public abstract StringDecoder createStringDecoder(Encoding encoding) throws UnsupportedEncodingException;
}
