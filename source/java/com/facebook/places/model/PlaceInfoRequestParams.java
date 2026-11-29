package com.facebook.places.model;

import java.util.HashSet;
import java.util.Set;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes4.dex */
public final class PlaceInfoRequestParams {
    private final Set<String> fields;
    private final String placeId;

    public static class Builder {
        private final Set<String> fields = new HashSet();
        private String placeId;

        public Builder addField(String str) {
            this.fields.add(str);
            return this;
        }

        public Builder addFields(String[] strArr) {
            for (String str : strArr) {
                this.fields.add(str);
            }
            return this;
        }

        public PlaceInfoRequestParams build() {
            return new PlaceInfoRequestParams(this);
        }

        public Builder setPlaceId(String str) {
            this.placeId = str;
            return this;
        }
    }

    private PlaceInfoRequestParams(Builder builder) {
        HashSet hashSet = new HashSet();
        this.fields = hashSet;
        this.placeId = builder.placeId;
        hashSet.addAll(builder.fields);
    }

    public Set<String> getFields() {
        return this.fields;
    }

    public String getPlaceId() {
        return this.placeId;
    }
}
