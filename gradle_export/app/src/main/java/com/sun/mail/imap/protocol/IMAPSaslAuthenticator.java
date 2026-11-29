package com.sun.mail.imap.protocol;

import com.huawei.hms.framework.common.ContainerUtils;
import com.sun.mail.auth.OAuth2SaslClientFactory;
import com.sun.mail.iap.Argument;
import com.sun.mail.iap.ProtocolException;
import com.sun.mail.iap.Response;
import com.sun.mail.util.ASCIIUtility;
import com.sun.mail.util.BASE64DecoderStream;
import com.sun.mail.util.BASE64EncoderStream;
import com.sun.mail.util.MailLogger;
import com.sun.mail.util.PropUtil;
import java.io.ByteArrayOutputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Properties;
import java.util.logging.Level;
import javax.security.auth.callback.Callback;
import javax.security.auth.callback.CallbackHandler;
import javax.security.auth.callback.NameCallback;
import javax.security.auth.callback.PasswordCallback;
import javax.security.sasl.RealmCallback;
import javax.security.sasl.RealmChoiceCallback;
import javax.security.sasl.Sasl;
import javax.security.sasl.SaslClient;
import javax.security.sasl.SaslException;

/* JADX INFO: loaded from: classes5.dex */
public class IMAPSaslAuthenticator implements SaslAuthenticator {
    private String host;
    private MailLogger logger;
    private String name;
    private IMAPProtocol pr;
    private Properties props;

    static {
        try {
            OAuth2SaslClientFactory.init();
        } catch (Throwable unused) {
        }
    }

    public IMAPSaslAuthenticator(IMAPProtocol iMAPProtocol, String str, Properties properties, MailLogger mailLogger, String str2) {
        this.pr = iMAPProtocol;
        this.name = str;
        this.props = properties;
        this.logger = mailLogger;
        this.host = str2;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x00fd  */
    @Override // com.sun.mail.imap.protocol.SaslAuthenticator
    public boolean authenticate(String[] strArr, final String str, String str2, final String str3, final String str4) throws ProtocolException {
        boolean z;
        String str5;
        boolean z2;
        boolean z3;
        byte[] bArrEvaluateChallenge;
        String string;
        synchronized (this.pr) {
            ArrayList arrayList = new ArrayList();
            if (this.logger.isLoggable(Level.FINE)) {
                this.logger.fine("SASL Mechanisms:");
                for (String str6 : strArr) {
                    this.logger.fine(" " + str6);
                }
                this.logger.fine("");
            }
            try {
                SaslClient saslClientCreateSaslClient = Sasl.createSaslClient(strArr, str2, this.name, this.host, this.props, new CallbackHandler() { // from class: com.sun.mail.imap.protocol.IMAPSaslAuthenticator.1
                    @Override // javax.security.auth.callback.CallbackHandler
                    public void handle(Callback[] callbackArr) {
                        if (IMAPSaslAuthenticator.this.logger.isLoggable(Level.FINE)) {
                            IMAPSaslAuthenticator.this.logger.fine("SASL callback length: " + callbackArr.length);
                        }
                        for (int i = 0; i < callbackArr.length; i++) {
                            if (IMAPSaslAuthenticator.this.logger.isLoggable(Level.FINE)) {
                                IMAPSaslAuthenticator.this.logger.fine("SASL callback " + i + ": " + callbackArr[i]);
                            }
                            Callback callback = callbackArr[i];
                            if (callback instanceof NameCallback) {
                                ((NameCallback) callback).setName(str3);
                            } else if (callback instanceof PasswordCallback) {
                                ((PasswordCallback) callback).setPassword(str4.toCharArray());
                            } else if (callback instanceof RealmCallback) {
                                RealmCallback realmCallback = (RealmCallback) callback;
                                String defaultText = str;
                                if (defaultText == null) {
                                    defaultText = realmCallback.getDefaultText();
                                }
                                realmCallback.setText(defaultText);
                            } else if (callback instanceof RealmChoiceCallback) {
                                RealmChoiceCallback realmChoiceCallback = (RealmChoiceCallback) callback;
                                if (str == null) {
                                    realmChoiceCallback.setSelectedIndex(realmChoiceCallback.getDefaultChoice());
                                } else {
                                    String[] choices = realmChoiceCallback.getChoices();
                                    for (int i2 = 0; i2 < choices.length; i2++) {
                                        if (choices[i2].equals(str)) {
                                            realmChoiceCallback.setSelectedIndex(i2);
                                            break;
                                        }
                                    }
                                }
                            }
                        }
                    }
                });
                if (saslClientCreateSaslClient == null) {
                    this.logger.fine("No SASL support");
                    throw new UnsupportedOperationException("No SASL support");
                }
                if (this.logger.isLoggable(Level.FINE)) {
                    this.logger.fine("SASL client " + saslClientCreateSaslClient.getMechanismName());
                }
                try {
                    Argument argument = new Argument();
                    argument.writeAtom(saslClientCreateSaslClient.getMechanismName());
                    if (this.pr.hasCapability("SASL-IR") && saslClientCreateSaslClient.hasInitialResponse()) {
                        byte[] bArrEvaluateChallenge2 = saslClientCreateSaslClient.evaluateChallenge(new byte[0]);
                        if (bArrEvaluateChallenge2.length > 0) {
                            byte[] bArrEncode = BASE64EncoderStream.encode(bArrEvaluateChallenge2);
                            string = ASCIIUtility.toString(bArrEncode, 0, bArrEncode.length);
                        } else {
                            string = ContainerUtils.KEY_VALUE_DELIMITER;
                        }
                        argument.writeAtom(string);
                    }
                    String strWriteCommand = this.pr.writeCommand("AUTHENTICATE", argument);
                    OutputStream iMAPOutputStream = this.pr.getIMAPOutputStream();
                    ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                    byte[] bArr = {13, 10};
                    boolean z4 = true;
                    if (saslClientCreateSaslClient.getMechanismName().equals("XGWTRUSTEDAPP")) {
                        if (PropUtil.getBooleanProperty(this.props, "mail." + this.name + ".sasl.xgwtrustedapphack.enable", true)) {
                            z = true;
                        } else {
                            z = false;
                        }
                    } else {
                        z = false;
                    }
                    boolean z5 = false;
                    Response responseByeResponse = null;
                    while (!z5) {
                        try {
                            responseByeResponse = this.pr.readResponse();
                            if (responseByeResponse.isContinuation()) {
                                if (saslClientCreateSaslClient.isComplete()) {
                                    z2 = z4;
                                    z3 = z;
                                    bArrEvaluateChallenge = null;
                                } else {
                                    byte[] newBytes = responseByeResponse.readByteArray().getNewBytes();
                                    z2 = z4;
                                    try {
                                        if (newBytes.length > 0) {
                                            newBytes = BASE64DecoderStream.decode(newBytes);
                                        }
                                        if (this.logger.isLoggable(Level.FINE)) {
                                            MailLogger mailLogger = this.logger;
                                            StringBuilder sb = new StringBuilder();
                                            sb.append("SASL challenge: ");
                                            z3 = z;
                                            try {
                                                sb.append(ASCIIUtility.toString(newBytes, 0, newBytes.length));
                                                sb.append(" :");
                                                mailLogger.fine(sb.toString());
                                            } catch (Exception e) {
                                                e = e;
                                                this.logger.log(Level.FINE, "SASL Exception", (Throwable) e);
                                                responseByeResponse = Response.byeResponse(e);
                                                z5 = z2;
                                                z4 = z5;
                                            }
                                        } else {
                                            z3 = z;
                                        }
                                        bArrEvaluateChallenge = saslClientCreateSaslClient.evaluateChallenge(newBytes);
                                    } catch (Exception e2) {
                                        e = e2;
                                        z3 = z;
                                        this.logger.log(Level.FINE, "SASL Exception", (Throwable) e);
                                        responseByeResponse = Response.byeResponse(e);
                                        z5 = z2;
                                        z4 = z5;
                                        z = z3;
                                    }
                                }
                                if (bArrEvaluateChallenge == null) {
                                    this.logger.fine("SASL no response");
                                    iMAPOutputStream.write(bArr);
                                    iMAPOutputStream.flush();
                                    byteArrayOutputStream.reset();
                                } else {
                                    if (this.logger.isLoggable(Level.FINE)) {
                                        this.logger.fine("SASL response: " + ASCIIUtility.toString(bArrEvaluateChallenge, 0, bArrEvaluateChallenge.length) + " :");
                                    }
                                    byte[] bArrEncode2 = BASE64EncoderStream.encode(bArrEvaluateChallenge);
                                    if (z3) {
                                        byteArrayOutputStream.write(ASCIIUtility.getBytes("XGWTRUSTEDAPP "));
                                    }
                                    byteArrayOutputStream.write(bArrEncode2);
                                    byteArrayOutputStream.write(bArr);
                                    iMAPOutputStream.write(byteArrayOutputStream.toByteArray());
                                    iMAPOutputStream.flush();
                                    byteArrayOutputStream.reset();
                                }
                            } else {
                                z2 = z4;
                                z3 = z;
                                if ((responseByeResponse.isTagged() && responseByeResponse.getTag().equals(strWriteCommand)) || responseByeResponse.isBYE()) {
                                    z5 = z2;
                                } else {
                                    arrayList.add(responseByeResponse);
                                }
                            }
                            z4 = z2;
                        } catch (Exception e3) {
                            e = e3;
                            z2 = z4;
                        }
                        z = z3;
                    }
                    boolean z6 = z4;
                    boolean z7 = z;
                    if (saslClientCreateSaslClient.isComplete() && (str5 = (String) saslClientCreateSaslClient.getNegotiatedProperty("javax.security.sasl.qop")) != null && (str5.equalsIgnoreCase("auth-int") || str5.equalsIgnoreCase("auth-conf"))) {
                        this.logger.fine("SASL Mechanism requires integrity or confidentiality");
                        return false;
                    }
                    Response[] responseArr = (Response[]) arrayList.toArray(new Response[arrayList.size()]);
                    this.pr.handleCapabilityResponse(responseArr);
                    this.pr.notifyResponseHandlers(responseArr);
                    this.pr.handleLoginResult(responseByeResponse);
                    this.pr.setCapabilities(responseByeResponse);
                    if (z7 && str2 != null) {
                        Argument argument2 = new Argument();
                        argument2.writeString(str2);
                        Response[] responseArrCommand = this.pr.command("LOGIN", argument2);
                        this.pr.notifyResponseHandlers(responseArrCommand);
                        this.pr.handleResult(responseArrCommand[responseArrCommand.length - 1]);
                        this.pr.setCapabilities(responseArrCommand[responseArrCommand.length - 1]);
                    }
                    return z6;
                } catch (Exception e4) {
                    this.logger.log(Level.FINE, "SASL AUTHENTICATE Exception", (Throwable) e4);
                    return false;
                }
            } catch (SaslException e5) {
                this.logger.log(Level.FINE, "Failed to create SASL client", e5);
                throw new UnsupportedOperationException(e5.getMessage(), e5);
            }
        }
    }
}
