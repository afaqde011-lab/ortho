# GEMINI.md — تعليمات الـ AI

ابدأ دائماً بقراءة `PROJECT_INDEX.md` ثم `README.md`.

1. المصدر الوحيد هو `base.apk` (com.app.orsozoxi). لا تستخدم أي مشروع أو APK آخر.
2. `clean_source/` هو السورس المعتمد للتعديل والتشغيل. `source/java/` و `gradle_export/` مرجع للتحقق.
3. لا تخترع أسماء أو ألوان. الأسماء من `strings.xml` والـ Manifest، والألوان من `res/values/colors.xml` الأصلي.
4. كل الشاشات تستخدم `ui/components/ScreenShell.kt`.
5. الصوت عبر `audio/SoundPlayer.kt` بـ `MediaPlayer` + `prepareAsync` + looping + معالجة أخطاء.
6. لا تضف أي مرجع Google (GMS/Firebase/Play/PairIP).
7. لا تخزّن token أو كلمة مرور في أي ملف.
8. أنت لا تشغّل تطبيقات Android — اكتفِ بالقراءة والتعديل.
