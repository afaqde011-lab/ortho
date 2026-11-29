package com.huawei.hms.framework.network.grs.f;

import android.content.Context;
import android.text.TextUtils;
import com.huawei.hms.framework.common.Logger;
import com.huawei.hms.framework.common.StringUtils;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public class c extends a {
    public c(Context context, boolean z) {
        this.e = z;
        if (a("grs_sdk_global_route_config.json", context) == 0) {
            this.d = true;
        }
    }

    private List<com.huawei.hms.framework.network.grs.local.model.b> a(JSONObject jSONObject) {
        JSONArray jSONArray;
        try {
            ArrayList arrayList = new ArrayList(16);
            Iterator<String> itKeys = jSONObject.keys();
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                com.huawei.hms.framework.network.grs.local.model.b bVar = new com.huawei.hms.framework.network.grs.local.model.b();
                bVar.b(next);
                JSONObject jSONObject2 = jSONObject.getJSONObject(next);
                bVar.c(jSONObject2.getString("name"));
                bVar.a(jSONObject2.getString("description"));
                if (jSONObject2.has("countriesOrAreas")) {
                    jSONArray = jSONObject2.getJSONArray("countriesOrAreas");
                } else if (jSONObject2.has("countries")) {
                    jSONArray = jSONObject2.getJSONArray("countries");
                } else {
                    Logger.w("LocalManagerV1", "current country or area group has not config countries or areas.");
                    jSONArray = null;
                }
                HashSet hashSet = new HashSet(16);
                if (jSONArray != null && jSONArray.length() != 0) {
                    for (int i = 0; i < jSONArray.length(); i++) {
                        hashSet.add((String) jSONArray.get(i));
                    }
                    bVar.a(hashSet);
                    arrayList.add(bVar);
                }
                return new ArrayList();
            }
            return arrayList;
        } catch (JSONException e) {
            Logger.w("LocalManagerV1", "parse countryGroups failed maybe json style is wrong. %s", StringUtils.anonymizeMessage(e.getMessage()));
            return new ArrayList();
        }
    }

    @Override // com.huawei.hms.framework.network.grs.f.a
    public int a(String str) {
        this.a = new com.huawei.hms.framework.network.grs.local.model.a();
        try {
            JSONObject jSONObject = new JSONObject(str).getJSONObject("application");
            String string = jSONObject.getString("name");
            long j = jSONObject.getLong("cacheControl");
            JSONArray jSONArray = jSONObject.getJSONArray("services");
            this.a.b(string);
            this.a.a(j);
            return (jSONArray == null || jSONArray.length() == 0) ? -1 : 0;
        } catch (JSONException e) {
            Logger.w("LocalManagerV1", "parse appbean failed maybe json style is wrong. %s", StringUtils.anonymizeMessage(e.getMessage()));
            return -1;
        }
    }

    public List<com.huawei.hms.framework.network.grs.local.model.b> a(JSONArray jSONArray, JSONObject jSONObject) {
        return (jSONObject == null || jSONObject.length() == 0) ? new ArrayList() : a(jSONObject);
    }

    @Override // com.huawei.hms.framework.network.grs.f.a
    public int b(String str) {
        JSONObject jSONObject;
        this.b = new ArrayList(16);
        try {
            JSONObject jSONObject2 = new JSONObject(str);
            if (jSONObject2.has("countryOrAreaGroups")) {
                jSONObject = jSONObject2.getJSONObject("countryOrAreaGroups");
            } else if (jSONObject2.has("countryGroups")) {
                jSONObject = jSONObject2.getJSONObject("countryGroups");
            } else {
                Logger.e("LocalManagerV1", "maybe local config json is wrong because the default countryOrAreaGroups isn't config.");
                jSONObject = null;
            }
            if (jSONObject == null) {
                return -1;
            }
            if (jSONObject.length() != 0) {
                this.b.addAll(a(jSONObject));
            }
            return 0;
        } catch (JSONException e) {
            Logger.w("LocalManagerV1", "parse countrygroup failed maybe json style is wrong. %s", StringUtils.anonymizeMessage(e.getMessage()));
            return -1;
        }
    }

    /* JADX WARN: Code duplicated, block: B:26:0x00a6 A[Catch: JSONException -> 0x0124, TryCatch #0 {JSONException -> 0x0124, blocks: (B:23:0x008a, B:24:0x00a0, B:26:0x00a6, B:28:0x00ba, B:30:0x00c0, B:32:0x00d1, B:21:0x0083, B:33:0x00e5, B:35:0x00f2, B:39:0x0101, B:41:0x010b, B:43:0x0112, B:44:0x0119, B:36:0x00f7, B:38:0x00fd, B:40:0x0106), top: B:54:0x008a }] */
    /* JADX WARN: Code duplicated, block: B:43:0x0112 A[Catch: JSONException -> 0x0124, TryCatch #0 {JSONException -> 0x0124, blocks: (B:23:0x008a, B:24:0x00a0, B:26:0x00a6, B:28:0x00ba, B:30:0x00c0, B:32:0x00d1, B:21:0x0083, B:33:0x00e5, B:35:0x00f2, B:39:0x0101, B:41:0x010b, B:43:0x0112, B:44:0x0119, B:36:0x00f7, B:38:0x00fd, B:40:0x0106), top: B:54:0x008a }] */
    @Override // com.huawei.hms.framework.network.grs.f.a
    public int e(String str) {
        char c;
        JSONObject jSONObject;
        String str2;
        String string;
        JSONObject jSONObject2;
        Iterator<String> itKeys;
        String next;
        String str3 = "countryGroup";
        String str4 = "countryOrAreaGroup";
        try {
            JSONObject jSONObject3 = new JSONObject(str).getJSONObject("services");
            Iterator<String> itKeys2 = jSONObject3.keys();
            while (itKeys2.hasNext()) {
                String next2 = itKeys2.next();
                com.huawei.hms.framework.network.grs.local.model.c cVar = new com.huawei.hms.framework.network.grs.local.model.c();
                cVar.b(next2);
                if (!this.g.contains(next2)) {
                    this.g.add(next2);
                    if (this.e) {
                        JSONObject jSONObject4 = jSONObject3.getJSONObject(next2);
                        cVar.c(jSONObject4.getString("routeBy"));
                        JSONArray jSONArray = jSONObject4.getJSONArray("servings");
                        int i = 0;
                        while (i < jSONArray.length()) {
                            JSONObject jSONObject5 = (JSONObject) jSONArray.get(i);
                            com.huawei.hms.framework.network.grs.local.model.d dVar = new com.huawei.hms.framework.network.grs.local.model.d();
                            try {
                                if (jSONObject5.has(str4)) {
                                    string = jSONObject5.getString(str4);
                                } else {
                                    if (jSONObject5.has(str3)) {
                                        string = jSONObject5.getString(str3);
                                    } else {
                                        c = 0;
                                        Logger.v("LocalManagerV1", "maybe this service routeBy is unconditional.");
                                        str2 = "no-country";
                                    }
                                    dVar.a(str2);
                                    jSONObject2 = jSONObject5.getJSONObject("addresses");
                                    String str5 = str3;
                                    ConcurrentHashMap concurrentHashMap = new ConcurrentHashMap(16);
                                    itKeys = jSONObject2.keys();
                                    while (itKeys.hasNext()) {
                                        itKeys = itKeys;
                                        next = itKeys.next();
                                        String string2 = jSONObject2.getString(next);
                                        if (TextUtils.isEmpty(next) && !TextUtils.isEmpty(string2)) {
                                            concurrentHashMap.put(next, jSONObject2.getString(next));
                                            str4 = str4;
                                        }
                                    }
                                    dVar.a(concurrentHashMap);
                                    cVar.a(dVar.b(), dVar);
                                    i++;
                                    str3 = str5;
                                    str4 = str4;
                                }
                                dVar.a(str2);
                                jSONObject2 = jSONObject5.getJSONObject("addresses");
                                String str6 = str3;
                                ConcurrentHashMap concurrentHashMap2 = new ConcurrentHashMap(16);
                                itKeys = jSONObject2.keys();
                                while (itKeys.hasNext()) {
                                    itKeys = itKeys;
                                    next = itKeys.next();
                                    String string3 = jSONObject2.getString(next);
                                    if (TextUtils.isEmpty(next)) {
                                    }
                                }
                                dVar.a(concurrentHashMap2);
                                cVar.a(dVar.b(), dVar);
                                i++;
                                str3 = str6;
                                str4 = str4;
                            } catch (JSONException e) {
                                e = e;
                                Object[] objArr = new Object[1];
                                objArr[c] = StringUtils.anonymizeMessage(e.getMessage());
                                Logger.w("LocalManagerV1", "parse 1.0 services failed maybe because of json style.please check! %s", objArr);
                                return -1;
                            }
                            str2 = string;
                            c = 0;
                        }
                        String str7 = str3;
                        String str8 = str4;
                        List<com.huawei.hms.framework.network.grs.local.model.b> listA = null;
                        if (jSONObject4.has("countryOrAreaGroups")) {
                            jSONObject = jSONObject4.getJSONObject("countryOrAreaGroups");
                        } else {
                            if (jSONObject4.has("countryGroups")) {
                                jSONObject = jSONObject4.getJSONObject("countryGroups");
                            } else {
                                Logger.v("LocalManagerV1", "service use default countryOrAreaGroup");
                            }
                            cVar.a(listA);
                            if (this.a == null) {
                                this.a = new com.huawei.hms.framework.network.grs.local.model.a();
                            }
                            this.a.a(next2, cVar);
                            str3 = str7;
                            str4 = str8;
                        }
                        listA = a((JSONArray) null, jSONObject);
                        cVar.a(listA);
                        if (this.a == null) {
                            this.a = new com.huawei.hms.framework.network.grs.local.model.a();
                        }
                        this.a.a(next2, cVar);
                        str3 = str7;
                        str4 = str8;
                    } else {
                        continue;
                    }
                }
            }
            return 0;
        } catch (JSONException e2) {
            e = e2;
            c = 0;
        }
    }
}
