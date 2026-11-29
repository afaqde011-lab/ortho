package com.app.orsozoxi.data

/** Local catalog rebuilt from the APK's res/values/strings.xml and assets/. */
data class Feature(val id: String, val title: String, val subtitle: String)
data class Reading(val title: String, val detail: String)
data class AudioTrack(val asset: String, val label: String)

object LocalRepository {
    val features = listOf(
        Feature("bible", "الكتاب المقدس", "أسفار الكتاب المقدس ومقدماته"),
        Feature("agpya", "صلوات الأجبية", "صلوات اليوم والليل"),
        Feature("psalmody", "إبصلمودية", "تسبحة يوم"),
        Feature("katamars", "القطمارس", "قطمارس الآحاد والأيام"),
        Feature("sagda", "صلوات السجدة", "صلوات السجدة"),
        Feature("sanksar", "سنكسار", "سنكسار اليوم"),
        Feature("saints", "القديسين", "سيرة القديسين"),
        Feature("media", "الصوت", "الملفات الصوتية"),
        Feature("about", "أسرة البرنامج", "عن التطبيق"),
    )

    val bible = listOf(
        Reading("الأنجيل", "أسفار الكتاب المقدس"),
        Reading("مقدمات الكتاب المقدس", "bible_intros"),
        Reading("أسئلة أسفار الكتاب المقدس", "bible_questions"),
        Reading("الغذاء اليومي في عام", "t_bible_one_year"),
    )

    val agpya = listOf(
        Reading("صلاة نصف الليل من الأجبية", "agpya_midnight"),
        Reading("صلاة باكر من الأجبية", "agpya_bakr"),
    )

    // Verbatim from the APK's res/values/arrays.xml -> string-array name="agby"
    val agpyaPrayers = listOf(
        "صلاة باكر",
        "صلاة الساعة الثالثة",
        "صلاة الساعة السادسة",
        "صلاة الساعة التاسعة",
        "صلاة الغروب",
        "صلاة النوم",
        "صلاة الخدمة الأولى",
        "صلاة الخدمة الثانية",
        "صلاة الخدمة الثالثة",
        "صلاة الستار",
    )

    // Real part titles per prayer, rebuilt from assets/agypa.orso
    fun agpyaParts(prayerIndex: Int): List<String> =
        AgpyaParts.byPrayer[prayerIndex] ?: AgpyaParts.byPrayer[0].orEmpty()

    val katamars = listOf(
        Reading("قطمارس الآحاد", "e_katamars_a7ad"),
        Reading("قطمارس الأيام", "e_katamars_ayam"),
    )

    val audioTracks = listOf(
        AudioTrack("music.mp3", "تسبحة"),
        AudioTrack("garaselkinisa.mp3", "جرس الكنيسة"),
        AudioTrack("record.ogg", "تسجيل"),
        AudioTrack("solved.ogg", "حل"),
    )

    fun feature(id: String): Feature? = features.find { it.id == id }
}
