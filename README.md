# أوّاب (Awwab) — Template

هيكل مشروع جاهز للتطبيق عليه.
**الجاهز:** main وapp، الـ theme والألوان والـ config والـ utils، الـ routes والـ bindings (مع TodoPage مؤقتة)،
StorageService وApiClient، بيانات الـ assets، سكريبت الأحاديث، وSQL الخاص بـ Supabase.
**الفارغ (تكتبه أنت):** كل الـ controllers والـ views والـ models وباقي الـ services.
في أول كل ملف فارغ تعليق يوضح مسؤوليته ومكان مرجعه.

## التشغيل

```
flutter pub get
flutter run --dart-define=SUPABASE_URL="https://pgrjfrrwirrcddyjylga.supabase.co" --dart-define=SUPABASE_ANON_KEY="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBncmpmcnJ3aXJyY2RkeWp5bGdhIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTM0MzMyMzQsImV4cCI6MjEwOTAwOTIzNH0.IE8GQc2r4uWzGEyeRyooBrDTWlYxaP2jF6zuFh4Q-VY"
```

المتوقع: شاشة TODO فيها أزرار لكل الشاشات. اتبع «دليل التنفيذ» (PDF) مرحلة بمرحلة.

> مجلدا android وios غير موجودين هنا: استخدم مجلداتك الحالية، أو شغّل `flutter create . --platforms=android,ios`.

# awwab
