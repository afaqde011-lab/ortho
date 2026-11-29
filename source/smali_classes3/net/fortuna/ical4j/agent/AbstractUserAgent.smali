.class public abstract Lnet/fortuna/ical4j/agent/AbstractUserAgent;
.super Ljava/lang/Object;
.source "AbstractUserAgent.java"

# interfaces
.implements Lnet/fortuna/ical4j/agent/UserAgent;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lnet/fortuna/ical4j/model/component/CalendarComponent;",
        ">",
        "Ljava/lang/Object;",
        "Lnet/fortuna/ical4j/agent/UserAgent<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final prodId:Lnet/fortuna/ical4j/model/property/ProdId;

.field private final transformers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lnet/fortuna/ical4j/model/property/Method;",
            "Lnet/fortuna/ical4j/transform/Transformer<",
            "Lnet/fortuna/ical4j/model/Calendar;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lnet/fortuna/ical4j/model/property/ProdId;Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lnet/fortuna/ical4j/agent/AbstractUserAgent;->prodId:Lnet/fortuna/ical4j/model/property/ProdId;

    .line 27
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lnet/fortuna/ical4j/agent/AbstractUserAgent;->transformers:Ljava/util/Map;

    .line 28
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->PUBLISH:Lnet/fortuna/ical4j/model/property/Method;

    new-instance v1, Lnet/fortuna/ical4j/transform/PublishTransformer;

    const/4 v2, 0x1

    invoke-direct {v1, p2, p3, v2}, Lnet/fortuna/ical4j/transform/PublishTransformer;-><init>(Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;Z)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->REQUEST:Lnet/fortuna/ical4j/model/property/Method;

    new-instance v1, Lnet/fortuna/ical4j/transform/RequestTransformer;

    invoke-direct {v1, p2, p3}, Lnet/fortuna/ical4j/transform/RequestTransformer;-><init>(Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->ADD:Lnet/fortuna/ical4j/model/property/Method;

    new-instance v1, Lnet/fortuna/ical4j/transform/AddTransformer;

    invoke-direct {v1, p2, p3}, Lnet/fortuna/ical4j/transform/AddTransformer;-><init>(Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->CANCEL:Lnet/fortuna/ical4j/model/property/Method;

    new-instance v1, Lnet/fortuna/ical4j/transform/CancelTransformer;

    invoke-direct {v1, p2, p3}, Lnet/fortuna/ical4j/transform/CancelTransformer;-><init>(Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->REPLY:Lnet/fortuna/ical4j/model/property/Method;

    new-instance v1, Lnet/fortuna/ical4j/transform/ReplyTransformer;

    invoke-direct {v1, p3}, Lnet/fortuna/ical4j/transform/ReplyTransformer;-><init>(Lnet/fortuna/ical4j/util/UidGenerator;)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->REFRESH:Lnet/fortuna/ical4j/model/property/Method;

    new-instance v1, Lnet/fortuna/ical4j/transform/RefreshTransformer;

    invoke-direct {v1, p3}, Lnet/fortuna/ical4j/transform/RefreshTransformer;-><init>(Lnet/fortuna/ical4j/util/UidGenerator;)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->COUNTER:Lnet/fortuna/ical4j/model/property/Method;

    new-instance v1, Lnet/fortuna/ical4j/transform/CounterTransformer;

    invoke-direct {v1, p3}, Lnet/fortuna/ical4j/transform/CounterTransformer;-><init>(Lnet/fortuna/ical4j/util/UidGenerator;)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lnet/fortuna/ical4j/model/property/Method;->DECLINE_COUNTER:Lnet/fortuna/ical4j/model/property/Method;

    new-instance v1, Lnet/fortuna/ical4j/transform/DeclineCounterTransformer;

    invoke-direct {v1, p2, p3}, Lnet/fortuna/ical4j/transform/DeclineCounterTransformer;-><init>(Lnet/fortuna/ical4j/model/property/Organizer;Lnet/fortuna/ical4j/util/UidGenerator;)V

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public getProdId()Lnet/fortuna/ical4j/model/property/ProdId;
    .locals 1

    .line 53
    iget-object v0, p0, Lnet/fortuna/ical4j/agent/AbstractUserAgent;->prodId:Lnet/fortuna/ical4j/model/property/ProdId;

    return-object v0
.end method

.method protected transform(Lnet/fortuna/ical4j/model/property/Method;Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 1

    .line 47
    iget-object v0, p0, Lnet/fortuna/ical4j/agent/AbstractUserAgent;->transformers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/fortuna/ical4j/transform/Transformer;

    .line 48
    invoke-interface {p1, p2}, Lnet/fortuna/ical4j/transform/Transformer;->transform(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method

.method protected final varargs wrap(Lnet/fortuna/ical4j/model/property/Method;[Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/fortuna/ical4j/model/property/Method;",
            "[TT;)",
            "Lnet/fortuna/ical4j/model/Calendar;"
        }
    .end annotation

    .annotation runtime Ljava/lang/SafeVarargs;
    .end annotation

    .line 40
    invoke-static {p2}, Lnet/fortuna/ical4j/util/Calendars;->wrap([Lnet/fortuna/ical4j/model/component/CalendarComponent;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p2

    .line 41
    invoke-virtual {p2}, Lnet/fortuna/ical4j/model/Calendar;->getProperties()Lnet/fortuna/ical4j/model/PropertyList;

    move-result-object v0

    iget-object v1, p0, Lnet/fortuna/ical4j/agent/AbstractUserAgent;->prodId:Lnet/fortuna/ical4j/model/property/ProdId;

    invoke-virtual {v0, v1}, Lnet/fortuna/ical4j/model/PropertyList;->add(Lnet/fortuna/ical4j/model/Property;)Z

    .line 42
    invoke-virtual {p2}, Lnet/fortuna/ical4j/model/Calendar;->getProperties()Lnet/fortuna/ical4j/model/PropertyList;

    move-result-object v0

    sget-object v1, Lnet/fortuna/ical4j/model/property/Version;->VERSION_2_0:Lnet/fortuna/ical4j/model/property/Version;

    invoke-virtual {v0, v1}, Lnet/fortuna/ical4j/model/PropertyList;->add(Lnet/fortuna/ical4j/model/Property;)Z

    .line 43
    invoke-virtual {p0, p1, p2}, Lnet/fortuna/ical4j/agent/AbstractUserAgent;->transform(Lnet/fortuna/ical4j/model/property/Method;Lnet/fortuna/ical4j/model/Calendar;)Lnet/fortuna/ical4j/model/Calendar;

    move-result-object p1

    return-object p1
.end method
