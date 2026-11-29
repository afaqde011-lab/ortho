package org.jsoup.nodes;

import com.facebook.internal.NativeProtocol;
import com.facebook.share.internal.ShareConstants;
import com.google.firebase.analytics.FirebaseAnalytics;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.DebugKt;
import org.apache.http.client.methods.HttpPost;
import org.jsoup.Connection;
import org.jsoup.Jsoup;
import org.jsoup.helper.HttpConnection;
import org.jsoup.helper.Validate;
import org.jsoup.parser.Tag;
import org.jsoup.select.Elements;

/* JADX INFO: loaded from: classes6.dex */
public class FormElement extends Element {
    private final Elements elements;

    public FormElement(Tag tag, String str, Attributes attributes) {
        super(tag, str, attributes);
        this.elements = new Elements();
    }

    public Elements elements() {
        return this.elements;
    }

    public FormElement addElement(Element element) {
        this.elements.add(element);
        return this;
    }

    @Override // org.jsoup.nodes.Node
    protected void removeChild(Node node) {
        super.removeChild(node);
        this.elements.remove(node);
    }

    public Connection submit() {
        String strAbsUrl = hasAttr(NativeProtocol.WEB_DIALOG_ACTION) ? absUrl(NativeProtocol.WEB_DIALOG_ACTION) : baseUri();
        Validate.notEmpty(strAbsUrl, "Could not determine a form action URL for submit. Ensure you set a base URI when parsing.");
        return Jsoup.connect(strAbsUrl).data(formData()).method(attr(FirebaseAnalytics.Param.METHOD).toUpperCase().equals(HttpPost.METHOD_NAME) ? Connection.Method.POST : Connection.Method.GET);
    }

    public List<Connection.KeyVal> formData() {
        Element elementFirst;
        ArrayList arrayList = new ArrayList();
        for (Element element : this.elements) {
            if (element.tag().isFormSubmittable() && !element.hasAttr("disabled")) {
                String strAttr = element.attr("name");
                if (strAttr.length() != 0) {
                    String strAttr2 = element.attr(ShareConstants.MEDIA_TYPE);
                    if (!strAttr2.equalsIgnoreCase("button")) {
                        if ("select".equals(element.normalName())) {
                            Iterator<Element> it2 = element.select("option[selected]").iterator();
                            boolean z = false;
                            while (it2.hasNext()) {
                                arrayList.add(HttpConnection.KeyVal.create(strAttr, it2.next().val()));
                                z = true;
                            }
                            if (!z && (elementFirst = element.select("option").first()) != null) {
                                arrayList.add(HttpConnection.KeyVal.create(strAttr, elementFirst.val()));
                            }
                        } else if ("checkbox".equalsIgnoreCase(strAttr2) || "radio".equalsIgnoreCase(strAttr2)) {
                            if (element.hasAttr("checked")) {
                                arrayList.add(HttpConnection.KeyVal.create(strAttr, element.val().length() > 0 ? element.val() : DebugKt.DEBUG_PROPERTY_VALUE_ON));
                            }
                        } else {
                            arrayList.add(HttpConnection.KeyVal.create(strAttr, element.val()));
                        }
                    }
                }
            }
        }
        return arrayList;
    }

    @Override // org.jsoup.nodes.Element, org.jsoup.nodes.Node
    /* JADX INFO: renamed from: clone */
    public FormElement mo9673clone() {
        return (FormElement) super.mo9673clone();
    }
}
