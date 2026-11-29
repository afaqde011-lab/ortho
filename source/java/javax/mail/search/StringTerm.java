package javax.mail.search;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public abstract class StringTerm extends SearchTerm {
    private static final long serialVersionUID = 1274042129007696269L;
    protected boolean ignoreCase;
    protected String pattern;

    protected StringTerm(String str) {
        this.pattern = str;
        this.ignoreCase = true;
    }

    protected StringTerm(String str, boolean z) {
        this.pattern = str;
        this.ignoreCase = z;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof StringTerm)) {
            return false;
        }
        StringTerm stringTerm = (StringTerm) obj;
        if (this.ignoreCase) {
            return stringTerm.pattern.equalsIgnoreCase(this.pattern) && stringTerm.ignoreCase == this.ignoreCase;
        }
        return stringTerm.pattern.equals(this.pattern) && stringTerm.ignoreCase == this.ignoreCase;
    }

    public boolean getIgnoreCase() {
        return this.ignoreCase;
    }

    public String getPattern() {
        return this.pattern;
    }

    public int hashCode() {
        return this.ignoreCase ? this.pattern.hashCode() : ~this.pattern.hashCode();
    }

    protected boolean match(String str) {
        int length = str.length() - this.pattern.length();
        int i = 0;
        while (i <= length) {
            boolean z = this.ignoreCase;
            String str2 = this.pattern;
            String str3 = str;
            if (str3.regionMatches(z, i, str2, 0, str2.length())) {
                return true;
            }
            i++;
            str = str3;
        }
        return false;
    }
}
