# PROJECT_INDEX.md

```
base.apk  →  bin/dex/classes*.dex  →  out/dex_1..6  →  source/java/
          →  out/decoded (apktool) → source/res, assets, lib, smali, manifest
          →  gradle_export (jadx -e)
          →  clean_source (Kotlin/Compose)
```

## الشاشات الحقيقية من الـ APK

MainActivity · SplashScreen · AgpyaActivity · Bible_options · Media_options ·
Katamaras · MainActivity_psalmody_sanawy · SagdaActivity · MainActivity_sanksar ·
MainActivity_dallal · MainActivity_kholagy · AkwalActivity · saints.NewSaintsSelectionActivity

## المميزات في clean_source

Home · Bible · Agpya · Psalmody · Katamars · Sagda · Sanksar · Saints · Media · About · Player

## الألوان من colors.xml

primary #33479f · primaryDark #131d72 · accent #ee7429 · background #f5f5f5 · white_blue #5cbee1

## الحالة

- [x] مسح كل الملفات القديمة والعمل على base.apk فقط
- [x] أدوات jadx/apktool
- [x] فكّ dex منفصل + apktool
- [ ] دمج source/java وتنظيف Google
- [ ] gradle_export
- [ ] رفع السورس على ortho.git
