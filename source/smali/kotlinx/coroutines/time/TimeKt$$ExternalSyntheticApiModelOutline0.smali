.class public final synthetic Lkotlinx/coroutines/time/TimeKt$$ExternalSyntheticApiModelOutline0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"


# direct methods
.method public static bridge synthetic m(Ljava/time/Duration;)I
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Duration;->getNano()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/Duration;Ljava/time/Duration;)I
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/Duration;->compareTo(Ljava/time/Duration;)I

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/LocalDateTime;)I
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/LocalDateTime;->getDayOfMonth()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/Period;)I
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Period;->getYears()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/ZoneOffset;)I
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/ZoneOffset;->hashCode()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/zone/ZoneOffsetTransitionRule;)I
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransitionRule;->getDayOfMonthIndicator()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/Duration;)J
    .locals 2

    .line 0
    invoke-virtual {p0}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public static bridge synthetic m(Ljava/util/Map;Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;
    .locals 0

    .line 0
    invoke-interface {p0, p1, p2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletableFuture;)Ljava/lang/Object;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/util/concurrent/CompletableFuture;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Lkotlinx/coroutines/internal/ClassValueCtorCache$cache$1;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Lkotlinx/coroutines/internal/ClassValueCtorCache$cache$1;->get(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/DayOfWeek;)Ljava/lang/String;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/DayOfWeek;->name()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/Duration;)Ljava/lang/String;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Duration;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/Period;)Ljava/lang/String;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Period;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletionException;)Ljava/lang/Throwable;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/util/concurrent/CompletionException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/zone/ZoneOffsetTransitionRule;)Ljava/time/DayOfWeek;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransitionRule;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m()Ljava/time/Duration;
    .locals 1

    .line 0
    sget-object v0, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    return-object v0
.end method

.method public static bridge synthetic m(J)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-static {p0, p1}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(JJ)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-static {p0, p1, p2, p3}, Ljava/time/Duration;->ofSeconds(JJ)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/CharSequence;)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/time/Duration;->parse(Ljava/lang/CharSequence;)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/time/Duration;
    .locals 0

    .line 0
    check-cast p0, Ljava/time/Duration;

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/Duration;)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Duration;->negated()Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/Duration;J)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0, p1, p2}, Ljava/time/Duration;->minusDays(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/temporal/ChronoUnit;)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/temporal/ChronoUnit;->getDuration()Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/temporal/TemporalAmount;)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/time/Duration;->from(Ljava/time/temporal/TemporalAmount;)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/Instant;Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/Instant;->minus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/temporal/TemporalAccessor;)Ljava/time/Instant;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/time/Instant;->from(Ljava/time/temporal/TemporalAccessor;)Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Lnet/fortuna/ical4j/model/DateTime;)Ljava/time/Instant;
    .locals 0

    .line 0
    invoke-virtual {p0}, Lnet/fortuna/ical4j/model/DateTime;->toInstant()Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/LocalDateTime;I)Ljava/time/LocalDateTime;
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/LocalDateTime;->withDayOfMonth(I)Ljava/time/LocalDateTime;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/LocalDateTime;Ljava/time/temporal/TemporalAdjuster;)Ljava/time/LocalDateTime;
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/LocalDateTime;->with(Ljava/time/temporal/TemporalAdjuster;)Ljava/time/LocalDateTime;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/LocalDateTime;Ljava/time/temporal/TemporalAmount;)Ljava/time/LocalDateTime;
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/LocalDateTime;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/LocalDateTime;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/ZoneId;)Ljava/time/LocalDateTime;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/time/LocalDateTime;->now(Ljava/time/ZoneId;)Ljava/time/LocalDateTime;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/zone/ZoneOffsetTransition;)Ljava/time/LocalDateTime;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransition;->getDateTimeBefore()Ljava/time/LocalDateTime;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/zone/ZoneOffsetTransitionRule;)Ljava/time/LocalTime;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransitionRule;->getLocalTime()Ljava/time/LocalTime;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/LocalDateTime;)Ljava/time/Month;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/LocalDateTime;->getMonth()Ljava/time/Month;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/zone/ZoneOffsetTransitionRule;)Ljava/time/Month;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransitionRule;->getMonth()Ljava/time/Month;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m()Ljava/time/Period;
    .locals 1

    .line 0
    sget-object v0, Ljava/time/Period;->ZERO:Ljava/time/Period;

    return-object v0
.end method

.method public static bridge synthetic m(I)Ljava/time/Period;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/time/Period;->ofDays(I)Ljava/time/Period;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/CharSequence;)Ljava/time/Period;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/time/Period;->parse(Ljava/lang/CharSequence;)Ljava/time/Period;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/time/Period;
    .locals 0

    .line 0
    check-cast p0, Ljava/time/Period;

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/Period;)Ljava/time/Period;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Period;->negated()Ljava/time/Period;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/String;Ljava/util/Map;)Ljava/time/ZoneId;
    .locals 0

    .line 0
    invoke-static {p0, p1}, Ljava/time/ZoneId;->of(Ljava/lang/String;Ljava/util/Map;)Ljava/time/ZoneId;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/zone/ZoneOffsetTransition;)Ljava/time/ZoneOffset;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransition;->getOffsetBefore()Ljava/time/ZoneOffset;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/zone/ZoneOffsetTransitionRule;)Ljava/time/ZoneOffset;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransitionRule;->getOffsetBefore()Ljava/time/ZoneOffset;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m()Ljava/time/temporal/ChronoUnit;
    .locals 1

    .line 0
    sget-object v0, Ljava/time/temporal/ChronoUnit;->MILLIS:Ljava/time/temporal/ChronoUnit;

    return-object v0
.end method

.method public static bridge synthetic m(Ljava/time/temporal/TemporalAmount;Ljava/time/temporal/Temporal;)Ljava/time/temporal/Temporal;
    .locals 0

    .line 0
    invoke-interface {p0, p1}, Ljava/time/temporal/TemporalAmount;->addTo(Ljava/time/temporal/Temporal;)Ljava/time/temporal/Temporal;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/DayOfWeek;)Ljava/time/temporal/TemporalAdjuster;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/time/temporal/TemporalAdjusters;->firstInMonth(Ljava/time/DayOfWeek;)Ljava/time/temporal/TemporalAdjuster;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/time/temporal/TemporalAmount;
    .locals 0

    .line 0
    check-cast p0, Ljava/time/temporal/TemporalAmount;

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/time/zone/ZoneOffsetTransition;
    .locals 0

    .line 0
    check-cast p0, Ljava/time/zone/ZoneOffsetTransition;

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/time/zone/ZoneOffsetTransitionRule;
    .locals 0

    .line 0
    check-cast p0, Ljava/time/zone/ZoneOffsetTransitionRule;

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/util/function/Function;)Ljava/util/Comparator;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/Instant;)Ljava/util/Date;
    .locals 0

    .line 0
    invoke-static {p0}, Lnet/fortuna/ical4j/model/Date;->from(Ljava/time/Instant;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/temporal/TemporalAmount;)Ljava/util/List;
    .locals 0

    .line 0
    invoke-interface {p0}, Ljava/time/temporal/TemporalAmount;->getUnits()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/time/zone/ZoneRules;)Ljava/util/List;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneRules;->getTransitions()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m()Ljava/util/Map;
    .locals 1

    .line 0
    sget-object v0, Ljava/time/ZoneId;->SHORT_IDS:Ljava/util/Map;

    return-object v0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/util/Optional;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic m()Ljava/util/concurrent/CompletableFuture;
    .locals 1

    .line 0
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    return-object v0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletableFuture;Ljava/util/function/BiFunction;)Ljava/util/concurrent/CompletableFuture;
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->handle(Ljava/util/function/BiFunction;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletionStage;)Ljava/util/concurrent/CompletableFuture;
    .locals 0

    .line 0
    invoke-interface {p0}, Ljava/util/concurrent/CompletionStage;->toCompletableFuture()Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/util/concurrent/CompletionException;
    .locals 0

    .line 0
    check-cast p0, Ljava/util/concurrent/CompletionException;

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletionStage;Ljava/util/function/BiFunction;)Ljava/util/concurrent/CompletionStage;
    .locals 0

    .line 0
    invoke-interface {p0, p1}, Ljava/util/concurrent/CompletionStage;->handle(Ljava/util/function/BiFunction;)Ljava/util/concurrent/CompletionStage;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/util/function/BiFunction;
    .locals 0

    .line 0
    check-cast p0, Ljava/util/function/BiFunction;

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Ljava/util/function/Supplier;
    .locals 0

    .line 0
    check-cast p0, Ljava/util/function/Supplier;

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;
    .locals 0

    .line 0
    invoke-static {p0, p1, p2}, Ljava/util/stream/Collectors;->joining(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/util/stream/Collector;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/util/List;)Ljava/util/stream/Stream;
    .locals 0

    .line 0
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/util/stream/Stream;Ljava/util/function/Function;)Ljava/util/stream/Stream;
    .locals 0

    .line 0
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Ljava/util/stream/Stream;Ljava/util/function/Predicate;)Ljava/util/stream/Stream;
    .locals 0

    .line 0
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m(Lnet/fortuna/ical4j/model/ComponentList;Ljava/util/Comparator;)V
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/model/ComponentList;->sort(Ljava/util/Comparator;)V

    return-void
.end method

.method public static bridge synthetic m(Lnet/fortuna/ical4j/model/PropertyList;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Lnet/fortuna/ical4j/model/PropertyList;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public static bridge synthetic m(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    instance-of p0, p0, Ljava/util/concurrent/CompletionException;

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/Duration;)Z
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Duration;->isNegative()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/Duration;Ljava/lang/Object;)Z
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/Duration;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/Period;)Z
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Period;->isNegative()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/Period;Ljava/lang/Object;)Z
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/Period;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/time/temporal/TemporalUnit;)Z
    .locals 0

    .line 0
    invoke-interface {p0}, Ljava/time/temporal/TemporalUnit;->isDateBased()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletableFuture;)Z
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletableFuture;Ljava/lang/Object;)Z
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletableFuture;Ljava/lang/Throwable;)Z
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/util/concurrent/CompletableFuture;Z)Z
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->cancel(Z)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/util/function/Predicate;Ljava/lang/Object;)Z
    .locals 0

    .line 0
    invoke-interface {p0, p1}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m(Ljava/util/stream/Stream;Ljava/util/function/Predicate;)Z
    .locals 0

    .line 0
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic m$1(Ljava/time/Period;)I
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Period;->getMonths()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic m$1(J)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-static {p0, p1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/Duration;)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Duration;->abs()Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/Duration;J)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0, p1, p2}, Ljava/time/Duration;->minusHours(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/Instant;Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/Instant;->plus(Ljava/time/temporal/TemporalAmount;)Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/LocalDateTime;I)Ljava/time/LocalDateTime;
    .locals 0

    .line 0
    invoke-virtual {p0, p1}, Ljava/time/LocalDateTime;->withMonth(I)Ljava/time/LocalDateTime;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(I)Ljava/time/Period;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/time/Period;->ofWeeks(I)Ljava/time/Period;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/Period;)Ljava/time/Period;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Period;->normalized()Ljava/time/Period;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/zone/ZoneOffsetTransition;)Ljava/time/ZoneOffset;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransition;->getOffsetAfter()Ljava/time/ZoneOffset;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/zone/ZoneOffsetTransitionRule;)Ljava/time/ZoneOffset;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneOffsetTransitionRule;->getOffsetAfter()Ljava/time/ZoneOffset;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/Instant;)Ljava/util/Date;
    .locals 0

    .line 0
    invoke-static {p0}, Ljava/util/Date;->from(Ljava/time/Instant;)Ljava/util/Date;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/time/zone/ZoneRules;)Ljava/util/List;
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/zone/ZoneRules;->getTransitionRules()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/util/stream/Stream;Ljava/util/function/Function;)Ljava/util/stream/Stream;
    .locals 0

    .line 0
    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->flatMap(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$1(Ljava/lang/Object;)Z
    .locals 0

    .line 0
    instance-of p0, p0, Ljava/time/Period;

    return p0
.end method

.method public static bridge synthetic m$2(Ljava/time/Period;)I
    .locals 0

    .line 0
    invoke-virtual {p0}, Ljava/time/Period;->getDays()I

    move-result p0

    return p0
.end method

.method public static bridge synthetic m$2(Ljava/time/Duration;J)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0, p1, p2}, Ljava/time/Duration;->minusMinutes(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$3(Ljava/time/Duration;J)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0, p1, p2}, Ljava/time/Duration;->plusHours(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$4(Ljava/time/Duration;J)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0, p1, p2}, Ljava/time/Duration;->plusMinutes(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic m$5(Ljava/time/Duration;J)Ljava/time/Duration;
    .locals 0

    .line 0
    invoke-virtual {p0, p1, p2}, Ljava/time/Duration;->plusSeconds(J)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method
