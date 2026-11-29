package org.apache.http.conn.util;

import java.util.Collections;
import java.util.List;
import org.apache.http.util.Args;

/* JADX INFO: loaded from: classes6.dex */
public final class PublicSuffixList {

    /* JADX INFO: renamed from: exceptions, reason: collision with root package name */
    private final List<String> f112exceptions;
    private final List<String> rules;
    private final DomainType type;

    public PublicSuffixList(DomainType domainType, List<String> list, List<String> list2) {
        this.type = (DomainType) Args.notNull(domainType, "Domain type");
        this.rules = Collections.unmodifiableList((List) Args.notNull(list, "Domain suffix rules"));
        this.f112exceptions = Collections.unmodifiableList(list2 == null ? Collections.EMPTY_LIST : list2);
    }

    public PublicSuffixList(List<String> list, List<String> list2) {
        this(DomainType.UNKNOWN, list, list2);
    }

    public DomainType getType() {
        return this.type;
    }

    public List<String> getRules() {
        return this.rules;
    }

    public List<String> getExceptions() {
        return this.f112exceptions;
    }
}
