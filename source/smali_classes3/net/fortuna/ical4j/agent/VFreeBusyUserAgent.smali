.class public Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;
.super Lnet/fortuna/ical4j/agent/AbstractUserAgent;
.source "VFreeBusyUserAgent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/fortuna/ical4j/agent/AbstractUserAgent<",
        "Lnet/fortuna/ical4j/model/component/VFreeBusy;",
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
    check-cast p1, Lnet/fortuna/ical4j/model/component/VFreeBusy;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;->add(Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public add(Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 108
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [ADD] not supported by VFREEBUSY"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic cancel([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VFreeBusy;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;->cancel([Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs cancel([Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 117
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [CANCEL] not supported by VFREEBUSY"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public counter(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 135
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [COUNTER] not supported by VFREEBUSY"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public declineCounter(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 144
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [DECLINECOUNTER] not supported by VFREEBUSY"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public delegate(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 79
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "REQUEST delegation not supported by VFREEBUSY"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bridge synthetic publish([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VFreeBusy;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;->publish([Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs publish([Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 42
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->PUBLISH:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 43
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public bridge synthetic refresh(Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, Lnet/fortuna/ical4j/model/component/VFreeBusy;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;->refresh(Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public refresh(Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 126
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Method [REFRESH] not supported by VFREEBUSY"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public reply(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 97
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->REPLY:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;->transform(Lnet/fortuna/ical4j/model/property/Method;Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 98
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public bridge synthetic request([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 10
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VFreeBusy;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;->request([Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs request([Lnet/fortuna/ical4j/model/component/VFreeBusy;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 68
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->REQUEST:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VFreeBusyUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 69
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method
