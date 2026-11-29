.class public Lnet/fortuna/ical4j/agent/VEventUserAgent;
.super Lnet/fortuna/ical4j/agent/AbstractUserAgent;
.source "VEventUserAgent.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/fortuna/ical4j/agent/AbstractUserAgent<",
        "Lnet/fortuna/ical4j/model/component/VEvent;",
        ">;"
    }
.end annotation


# instance fields
.field private final delegateTransformer:Lnet/fortuna/ical4j/transform/RequestTransformer;


# direct methods
.method public constructor <init>(Lnet/fortuna/ical4j/model/property/ProdId;Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2, p3}, Lnet/fortuna/ical4j/agent/AbstractUserAgent;-><init>(Lnet/fortuna/ical4j/model/property/ProdId;Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V

    .line 17
    new-instance p1, Lnet/fortuna/ical4j/transform/RequestTransformer;

    invoke-direct {p1, p3}, Lnet/fortuna/ical4j/transform/RequestTransformer;-><init>(Lnet/fortuna/ical4j/util/UidGenerator;)V

    iput-object p1, p0, Lnet/fortuna/ical4j/agent/VEventUserAgent;->delegateTransformer:Lnet/fortuna/ical4j/transform/RequestTransformer;

    return-void
.end method


# virtual methods
.method public bridge synthetic add(Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 11
    check-cast p1, Lnet/fortuna/ical4j/model/component/VEvent;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->add(Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public add(Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 3

    .line 175
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->ADD:Lnet/fortuna/ical4j/model/property/Method;

    const/4 v1, 0x1

    new-array v1, v1, [Lnet/fortuna/ical4j/model/component/VEvent;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 176
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public bridge synthetic cancel([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 11
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VEvent;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->cancel([Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs cancel([Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 218
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->CANCEL:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 219
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public counter(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 266
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->COUNTER:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->transform(Lnet/fortuna/ical4j/model/property/Method;Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 267
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public declineCounter(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 284
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->DECLINE_COUNTER:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->transform(Lnet/fortuna/ical4j/model/property/Method;Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 285
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public delegate(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 99
    iget-object v0, p0, Lnet/fortuna/ical4j/agent/VEventUserAgent;->delegateTransformer:Lnet/fortuna/ical4j/transform/RequestTransformer;

    invoke-virtual {v0, p1}, Lnet/fortuna/ical4j/transform/RequestTransformer;->transform(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 100
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public bridge synthetic publish([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 11
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VEvent;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->publish([Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs publish([Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 37
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->PUBLISH:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 38
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public bridge synthetic refresh(Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 11
    check-cast p1, Lnet/fortuna/ical4j/model/component/VEvent;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->refresh(Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public refresh(Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 3

    .line 238
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->REFRESH:Lnet/fortuna/ical4j/model/property/Method;

    const/4 v1, 0x1

    new-array v1, v1, [Lnet/fortuna/ical4j/model/component/VEvent;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 239
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public reply(Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 147
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->REPLY:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->transform(Lnet/fortuna/ical4j/model/property/Method;Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 148
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method

.method public bridge synthetic request([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 0

    .line 11
    check-cast p1, [Lnet/fortuna/ical4j/model/component/VEvent;

    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->request([Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method

.method public varargs request([Lnet/fortuna/ical4j/model/component/VEvent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 92
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->REQUEST:Lnet/fortuna/ical4j/model/property/Method;

    invoke-virtual {p0, v0, p1}, Lnet/fortuna/ical4j/agent/VEventUserAgent;->wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    .line 93
    invoke-virtual {p1}, Lnet/fortuna/ical4j/model/Calendar;->validate()V

    return-object p1
.end method
