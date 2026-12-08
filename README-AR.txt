3EQTO — المرحلة 01: أساس محرك الإضافة الهندسية
المستودع: https://github.com/3EGY/3EQTO
النسخة الأصلية: b3782097a35ef22e1598ffc9bc8e0565f46cbf95 (main)
الفرع المقترح: feature/multi-discipline-foundation

هذه حزمة تغييرات وليست نسخة كاملة من المستودع. تعذر تنزيل المستودع إلى بيئة التنفيذ، لكن تمت قراءة أجزاء الكود الأصلية من GitHub. لا تستبدل مجلد مشروعك بالحزمة.

الطريقة الأولى (GitHub Desktop):
1. افتح المشروع الأصلي أو اعمل Clone من GitHub Desktop. اختر main واعمل Fetch origin.
2. فك ضغط الحزمة خارج المشروع.
3. افتح Apply-3EQTO.cmd وأدخل مسار مجلد المشروع الأصلي. إذا اخترت مسارًا غير موجود، يحاول السكربت استنساخ المستودع إليه.
4. السكربت يتحقق من النسخة الأصلية ومن أن ملفاتك نظيفة، ويتحقق من قابلية تطبيق الرقعة، ثم ينشئ فرعًا محليًا ويطبق التعديلات دون رفعها أو اعتمادها.
5. افتح الفرع في GitHub Desktop، راجع Changes، ثم Commit to feature/multi-discipline-foundation وبعده Publish branch.
6. من Actions > Build unsigned IPA > Run workflow اختر الفرع الجديد. حمل Artifact من صفحة البناء.

الطريقة الثانية (Git Bash أو Terminal في مجلد المشروع، إذا رفض Windows تشغيل PowerShell):
git status
git rev-parse HEAD
# تأكد من نظافة الملفات ومن تطابق البصمة أعلاه
git apply --check "/path/to/3EQTO-foundation.patch"
git switch -c feature/multi-discipline-foundation
git apply "/path/to/3EQTO-foundation.patch"
git diff --check
git status
# ثم Commit وPublish من GitHub Desktop.

التغييرات:
+ RoomSurveyElectrical/EngineeringPlacement.swift: تصنيفات أساسية مستقبلية ومحرك حسابات مشترك للارتفاع والمحاذاة حول الباب وتجميع النقاط.
+ Tools/test-engineering-placement.swift: 13 اختبارًا مستقلًا.
~ RoomSurveyElectrical/ElectricalEditorView.swift: توحيد حساب ارتفاع النقطة ومحاذاة الباب مع المحرك الجديد.
~ RoomSurveyElectrical/RoomViewer.swift: نفس المحرك في محرر 2D.
~ RoomSurveyElectrical/Models.swift: منع التجميع عند وجود فرق رأسي أكبر من مسافة التجميع.
~ .github/workflows/build-unsigned-ipa.yml: اسم تشغيل وفرع واضحان، اسم Artifact فريد، اختبار المحرك الجديد قبل Xcode، والحفاظ على التشغيل اليدوي لأي فرع وعلى البناء التلقائي لـ main فقط.
~ Tools/write-build-metadata.py: تسجيل اسم الفرع والمرجع ورقم التشغيل.
لا حذف ملفات، ولا تغيير صيغة حفظ المشاريع أو Bundle ID أو رقم الإصدار في هذه المرحلة. ملفات Swift الجديدة تلتقطها مجموعة Xcode المتزامنة تلقائيًا.

الحدود والاختبارات:
نجحت 13 حالة اختبار على Swift 6.2.1 بوضع لغة Swift 5. وتم فحص تطبيق الرقعة على مقتطفات المصدر الأصلية، وليس على نسخة Git كاملة؛ git apply --check على جهازك هو الفحص النهائي للتطابق. لم يتم بناء iOS أو تشغيل التطبيق على الهاتف هنا. لا تزال واجهات التخصصات الأخرى وإضافة عناصرها مؤجلة. المحرك الحالي يوحد جزءًا من الحسابات فقط. لا يتم تغيير الارتفاعات الافتراضية الموجودة. إذا لم يتسع جانبا الباب للمسافة المطلوبة فإن المحرك لا يقترح موضعًا وهميًا؛ يظل سلوك الواجهة الاحتياطي الحالي. اختبر هذا السيناريو على الهاتف. أرقام الإصدار تظل كما هي حتى لا تتعارض مع فحوص Build 50 الحالية. اسم ملف IPA الداخلي ثابت، والتمييز بين الفروع في اسم Artifact والبيانات الوصفية. IPA غير موقع ويحتاج توقيعًا صالحًا. نسخة main الأصلية لا تتغير.
