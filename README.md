# أرثوذكسى + القطمارس — سورس محلي

المصدر الوحيد: `base.apk` (الحزمة `com.app.orsozoxi`، الإصدار 13.10.0). لا تم استخدام أي APK آخر.

## الهيكل

| المسار | الوصف |
|---|---|
| `clean_source/` | سورس Kotlin + Jetpack Compose مقروء وقابل للتعديل (SDK 35، JDK 17). |
| `gradle_export/` | مشروع Android Gradle فيه الكود المُفكَّك كمرجع. |
| `source/java/` | مخرجات jadx لكل ملفات `classes*.dex` مدموجة. |
| `source/res/`, `source/assets/`, `source/lib/` | موارد وأصول ومكتبات الـ APK كما هي. |
| `source/smali*/`, `source/AndroidManifest.xml` | smali و Manifest بعد إزالة خدمات Google. |
| `bin/dex/` | ملفات dex المستخرجة من `base.apk`. |
| `out/` | مخرجات وسيطة وسجلات. |
| `tools/` | jadx 1.5.7 + apktool 3.0.3. |

## التصميم من الـ APK نفسه

الألوان منقولة حرفياً من `res/values/colors.xml`:
`colorPrimary #33479f`، `colorPrimaryDark #131d72`، `colorAccent #ee7429`،
`colorBackground #f5f5f5`، `bg_color #f3f3f3`، `white_blue #5cbee1`.
الأسماء والنصوص من `strings.xml`: أرثوذكسى + القطمارس، الكتاب المقدس، صلوات الأجبية،
إبصلمودية، القطمارس، صلوات السجدة، سنكسار، أسرة البرنامج.

لا توجد فيديوهات في هذا APK — المشغّل يعمل على الملفات الصوتية الموجودة في `res/raw/`
من خلال `assets/audio/` باستخدام `MediaPlayer` + `prepareAsync` + looping.

## التشغيل

```
cd clean_source
gradlew :app:assembleDebug
```

Google AI Studio يقرأ ويعدّل الكود لكنه **لا يشغّل تطبيقات Android**. التشغيل على جهاز/إيمولاتور.
