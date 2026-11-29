.class public Lnet/fortuna/ical4j/agent/VJournalUserAgent;
.super Lnet/fortuna/ical4j/agent/AbstractUserAgent;
.source "VJournalUserAgent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/fortuna/ical4j/agent/AbstractUserAgent<",
        "Lnet/fortuna/ical4j/model/component/VJournal;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lnet/fortuna/ical4j/model/property/ProdId;Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1, p2, p3}, Lnet/fortuna/ical4j/agent/AbstractUserAgent;-><init>(Lnet/fortuna/ical4j/model/property/ProdId;Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic add(Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, Lnet/fortuna/ical4j/model/component/VJournal;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VJournalUserAgent;->add(Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public add(Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 3

    .line 84
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->ADD:Lnet/fortuna/ical4j/model/property/Method;

    const/4 v1, 0x1

    new-array v1, v1, [Lnet/fortuna/ical4j/model/component/VJournal;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lnet/fortuna/ical4j/agent/VJournalUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 85
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public bridge synthetic cancel([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VJournal;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VJournalUserAgent;->cancel([Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs cancel([Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 122
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->CANCEL:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VJournalUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 123
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public counter(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 142
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [COUNTER] not supported by VJOURNAL"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public declineCounter(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 151
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [DECLINECOUNTER] not supported by VJOURNAL"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public delegate(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 51
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "REQUEST delegation not supported by VJOURNAL"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic publish([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VJournal;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VJournalUserAgent;->publish([Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs publish([Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 31
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->PUBLISH:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VJournalUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 32
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public bridge synthetic refresh(Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, Lnet/fortuna/ical4j/model/component/VJournal;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VJournalUserAgent;->refresh(Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public refresh(Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 133
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [REFRESH] not supported by VJOURNAL"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public reply(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 60
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [REPLY] not supported by VJOURNAL"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic request([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VJournal;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VJournalUserAgent;->request([Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs request([Lnet/fortuna/ical4j/model/component/VJournal;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 42
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [REQUEST] not supported by VJOURNAL"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
