# Nuvio Plus | نوفيو بلس

[العربية](#العربية) · [English](#english)

## العربية

**نوفيو بلس** نسخة مجتمعية غير رسمية من [Nuvio Mobile](https://github.com/NuvioMedia/NuvioMobile) لأندرويد، تركّز على المشغل والترجمة والتنزيلات. تعمل على **أندرويد 9 فأحدث** وتُثبَّت بجانب التطبيق الرسمي باسم **Nuvio Plus** ومعرّف `com.nuvio.app.plus`.

[تنزيل آخر إصدار](https://github.com/Mohammed4421/NuvioMobile/releases/latest) · [الإضافات والإصلاحات لكل تحديث](./RELEASE-HISTORY.md#العربية) · [شفرة أندرويد](https://github.com/Mohammed4421/NuvioMobile/tree/custom-subtitles)

### الميزات

- **المشغل:** ExoPlayer وMPV، مع مفاتيح مستقلة لإيماءات التقديم والترجيع والصوت والسطوع وتكبير الفيديو. قفل اللمس يمنع الإيماءات العرضية، ويمكن للمشغل تذكّر سطوعه.
- **الترجمة:** استيراد ملفات SRT وVTT وASS/SSA وTTML من الجهاز. اسحب الترجمة النصية الظاهرة لتغيير موضعها، أو كبّرها بإصبعين. تتوفر معاينة، وموضع مستقل لكل اتجاه، وضبط توقيت بخطوات 0.1 ثانية، واستعادة الملف المستورد وتأخيره لكل فيديو وملف شخصي. يدعم MPV مسار ترجمة ثانيًا أعلى الشاشة.
- **التنزيلات:** نزّل فيلمًا أو موسمًا كاملاً، وأوقف التنزيلات واستأنفها من المكتبة. اختر مجلدًا أو بطاقة SD، وفعّل Wi‑Fi فقط. يمكن حفظ حتى خمس ترجمات لكل لغة وعشر لكل تنزيل جديد.
- **لغات المحتوى:** اختر لغات العناوين والوصف والصور بمعزل عن لغة الواجهة. يعتمد تخصيص بيانات الإضافات على إمكانية مطابقة العمل مع TMDB.

### إضافات المحتوى

يوفّر التطبيق المشغل والمكتبة، وتأتي الفهارس والمصادر والترجمات من إضافات تختارها. افتح **الإضافات** في التطبيق، وأدخل رابط بيان الإضافة (Manifest URL)، وراجع بياناتها ثم أكّد التثبيت. قد تضيف الإضافة فهارس أو معلومات عن الأعمال أو مصادر تشغيل أو ترجمات، حسب ما توفره.

### التثبيت والتحديث

1. نزّل ملف `arm64-v8a` من صفحة الإصدار لمعظم الهواتف والأجهزة اللوحية، أو اختر الملف المطابق لمعمارية جهازك.
2. من Build 13 فأحدث، استخدم **الإعدادات ← التحديثات** أو ثبّت ملف APK الجديد فوق التطبيق. على Android 9، إذا كنت تستخدم Build 13 فثبّت التحديث يدويًا مرة واحدة.
3. عند الترقية من Build 12 على Android 9 فأحدث، نزّل ملف APK يدويًا وثبّته فوق التطبيق دون حذفه. إذا رفض أندرويد تحديث بناء أقدم، راجع ملاحظات الإصدار بدل حذف بيانات التطبيق.

إذا ظهرت مشكلة، دوّن رقم البناء وإصدار أندرويد والمحرك وخطوات تكرارها. احذف رموز الحساب وروابط البث الخاصة من أي سجل تشاركه. [الإصدارات وملاحظاتها](https://github.com/Mohammed4421/NuvioMobile/releases)

## English

**Nuvio Plus** is an unofficial community fork of [Nuvio Mobile](https://github.com/NuvioMedia/NuvioMobile) for Android, focused on playback, subtitles, and downloads. It runs on **Android 9 and later** and installs alongside the official app as **Nuvio Plus** (`com.nuvio.app.plus`).

[Download the latest release](https://github.com/Mohammed4421/NuvioMobile/releases/latest) · [Additions and fixes by build](./RELEASE-HISTORY.md#english) · [Android source](https://github.com/Mohammed4421/NuvioMobile/tree/custom-subtitles)

### Features

- **Player:** ExoPlayer and MPV, with separate gesture switches for seeking, volume, brightness, and video zoom. Touch lock prevents accidental gestures. The player can remember its own brightness.
- **Subtitles:** Import SRT, VTT, ASS/SSA, and TTML files. Drag visible text subtitles to move them or pinch to resize. Preview styling, set separate portrait and landscape positions, and adjust delay in 0.1-second steps. Imported tracks and delays can be restored per video and profile. MPV supports a second subtitle track at the top.
- **Downloads:** Download a movie or a whole season. Pause and resume from the library, choose a folder or SD card, and restrict transfers to Wi-Fi. New downloads can save up to five subtitle tracks per language and ten in total.
- **Content languages:** Set the languages of titles, descriptions, and artwork independently of the app language. Localizing add-on entries depends on matching the title to TMDB.

### Content add-ons

The app provides the player and library. Catalogs, sources, and subtitles come from the add-ons you choose. Open **Add-ons**, enter the add-on's manifest URL, review its details, and confirm installation. An add-on may supply catalogs, metadata, streams, or subtitles.

### Install and update

1. Download the `arm64-v8a` APK for most phones and tablets, or select the APK that matches your device architecture.
2. From Build 13 onward, use **Settings → Updates** or install the new APK over the existing app. On Android 9, update manually once if you're still on Build 13.
3. To upgrade from Build 12 on Android 9 or later, download the APK manually and install it over the app without uninstalling. If Android rejects an update from an older build, consult the release notes before deleting app data.

If you encounter a problem, record the build, Android version, player engine, and steps to reproduce it. Remove account tokens and private stream URLs from any logs you share. [Releases and notes](https://github.com/Mohammed4421/NuvioMobile/releases)

[GPL-3.0 license](./LICENSE) · [Upstream project](https://github.com/NuvioMedia/NuvioMobile)
