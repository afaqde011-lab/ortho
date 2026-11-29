package it.feio.android.omninotes.commons.models;

import java.util.Calendar;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes5.dex */
public class BaseCategory {
    private String color;
    private int count;
    private String description;
    private Long id;
    private String name;

    public BaseCategory() {
        this.id = Long.valueOf(Calendar.getInstance().getTimeInMillis());
    }

    public BaseCategory(BaseCategory baseCategory) {
        this(baseCategory.getId(), baseCategory.getName(), baseCategory.getDescription(), baseCategory.getColor());
    }

    public BaseCategory(Long l, String str, String str2, String str3) {
        this(l, str, str2, str3, 0);
    }

    public BaseCategory(Long l, String str, String str2, String str3, int i) {
        this.id = l;
        this.name = str;
        this.description = str2;
        this.color = str3;
        this.count = i;
    }

    public boolean equals(Object obj) {
        if (obj != null && obj.getClass().equals(getClass())) {
            try {
                BaseCategory baseCategory = (BaseCategory) obj;
                return (getColor() == baseCategory.getColor() || getColor().equals(baseCategory.getColor())) && (getDescription() == baseCategory.getDescription() || getDescription().equals(baseCategory.getDescription())) && ((getName() == baseCategory.getName() || getName().equals(baseCategory.getName())) && (getId() == baseCategory.getId() || getId().equals(baseCategory.getId())));
            } catch (ClassCastException unused) {
            }
        }
        return false;
    }

    public String getColor() {
        return this.color;
    }

    public int getCount() {
        return this.count;
    }

    public String getDescription() {
        return this.description;
    }

    public Long getId() {
        return this.id;
    }

    public String getName() {
        return this.name;
    }

    public void setColor(String str) {
        this.color = str;
    }

    public void setCount(int i) {
        this.count = i;
    }

    public void setDescription(String str) {
        this.description = str;
    }

    public void setId(Long l) {
        this.id = l;
    }

    public void setName(String str) {
        this.name = str;
    }
}
