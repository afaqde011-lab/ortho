package org.acra.config;

import android.content.Context;
import java.util.Map;
import org.acra.ACRAConstants;
import org.acra.annotation.AcraHttpSender;
import org.acra.security.KeyStoreFactory;
import org.acra.security.NoKeyStoreFactory;
import org.acra.sender.HttpSender;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes6.dex */
final class HttpSenderConfigurationBuilderImpl implements HttpSenderConfigurationBuilder {
    private String basicAuthLogin;
    private String basicAuthPassword;
    private String certificatePath;
    private String certificateType;
    private boolean compress;
    private int connectionTimeout;
    private final Context context;
    private final BaseHttpConfigurationBuilder delegate;
    private boolean dropReportsOnTimeout;
    private boolean enabled;
    private HttpSender.Method httpMethod;
    private Class<? extends KeyStoreFactory> keyStoreFactoryClass;
    private int resCertificate;
    private int socketTimeout;
    private String uri;

    HttpSenderConfigurationBuilderImpl(Context context) {
        AcraHttpSender acraHttpSender = (AcraHttpSender) context.getClass().getAnnotation(AcraHttpSender.class);
        this.context = context;
        this.enabled = acraHttpSender != null;
        this.delegate = new BaseHttpConfigurationBuilder();
        if (!this.enabled) {
            this.basicAuthLogin = ACRAConstants.NULL_VALUE;
            this.basicAuthPassword = ACRAConstants.NULL_VALUE;
            this.connectionTimeout = 5000;
            this.socketTimeout = 20000;
            this.dropReportsOnTimeout = false;
            this.keyStoreFactoryClass = NoKeyStoreFactory.class;
            this.certificatePath = "";
            this.resCertificate = 0;
            this.certificateType = ACRAConstants.DEFAULT_CERTIFICATE_TYPE;
            this.compress = false;
            return;
        }
        this.uri = acraHttpSender.uri();
        this.basicAuthLogin = acraHttpSender.basicAuthLogin();
        this.basicAuthPassword = acraHttpSender.basicAuthPassword();
        this.httpMethod = acraHttpSender.httpMethod();
        this.connectionTimeout = acraHttpSender.connectionTimeout();
        this.socketTimeout = acraHttpSender.socketTimeout();
        this.dropReportsOnTimeout = acraHttpSender.dropReportsOnTimeout();
        this.keyStoreFactoryClass = acraHttpSender.keyStoreFactoryClass();
        this.certificatePath = acraHttpSender.certificatePath();
        this.resCertificate = acraHttpSender.resCertificate();
        this.certificateType = acraHttpSender.certificateType();
        this.compress = acraHttpSender.compress();
    }

    String basicAuthLogin() {
        return this.basicAuthLogin;
    }

    String basicAuthPassword() {
        return this.basicAuthPassword;
    }

    @Override // org.acra.config.ConfigurationBuilder
    public HttpSenderConfiguration build() throws ACRAConfigurationException {
        if (this.enabled) {
            if (this.uri == null) {
                throw new ACRAConfigurationException("uri has to be set");
            }
            if (this.httpMethod == null) {
                throw new ACRAConfigurationException("httpMethod has to be set");
            }
        }
        return new HttpSenderConfiguration(this);
    }

    String certificatePath() {
        return this.certificatePath;
    }

    String certificateType() {
        return this.certificateType;
    }

    boolean compress() {
        return this.compress;
    }

    int connectionTimeout() {
        return this.connectionTimeout;
    }

    boolean dropReportsOnTimeout() {
        return this.dropReportsOnTimeout;
    }

    boolean enabled() {
        return this.enabled;
    }

    Map<String, String> httpHeaders() {
        return this.delegate.httpHeaders();
    }

    HttpSender.Method httpMethod() {
        return this.httpMethod;
    }

    Class<? extends KeyStoreFactory> keyStoreFactoryClass() {
        return this.keyStoreFactoryClass;
    }

    int resCertificate() {
        return this.resCertificate;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setBasicAuthLogin(String str) {
        this.basicAuthLogin = str;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setBasicAuthPassword(String str) {
        this.basicAuthPassword = str;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setCertificatePath(String str) {
        this.certificatePath = str;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setCertificateType(String str) {
        this.certificateType = str;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setCompress(boolean z) {
        this.compress = z;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setConnectionTimeout(int i) {
        this.connectionTimeout = i;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setDropReportsOnTimeout(boolean z) {
        this.dropReportsOnTimeout = z;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setEnabled(boolean z) {
        this.enabled = z;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public /* bridge */ /* synthetic */ HttpSenderConfigurationBuilder setHttpHeaders(Map map) {
        return setHttpHeaders((Map<String, String>) map);
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setHttpHeaders(Map<String, String> map) {
        this.delegate.setHttpHeaders(map);
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setHttpMethod(HttpSender.Method method) {
        this.httpMethod = method;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public /* bridge */ /* synthetic */ HttpSenderConfigurationBuilder setKeyStoreFactoryClass(Class cls) {
        return setKeyStoreFactoryClass((Class<? extends KeyStoreFactory>) cls);
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setKeyStoreFactoryClass(Class<? extends KeyStoreFactory> cls) {
        this.keyStoreFactoryClass = cls;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setResCertificate(int i) {
        this.resCertificate = i;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setSocketTimeout(int i) {
        this.socketTimeout = i;
        return this;
    }

    @Override // org.acra.config.HttpSenderConfigurationBuilder
    public HttpSenderConfigurationBuilderImpl setUri(String str) {
        this.uri = str;
        return this;
    }

    int socketTimeout() {
        return this.socketTimeout;
    }

    String uri() {
        return this.uri;
    }
}
