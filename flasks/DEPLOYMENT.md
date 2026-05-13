# نشر مشروع الأسطورة

## إعداد Backend Django

1. انتقل إلى المجلد الرئيسي:
   ```bash
   cd c:\مشاريعي\flasks\backend
   ```
2. أنشئ بيئة افتراضية وثبت التبعيات:
   ```bash
   python -m venv venv
   .\venv\Scripts\activate
   pip install -r requirements.txt
   ```
3. نفذ الترحيلات:
   ```bash
   python manage.py migrate
   ```
4. أنشئ مستخدم مدير:
   ```bash
   python manage.py createsuperuser
   ```
5. شغّل الخادم محلياً:
   ```bash
   python manage.py runserver
   ```

## نشر على Render أو Heroku

- Render: اربط المستودع وحدد الأمر `gunicorn backend.legend_backend.wsgi:application`.
- Heroku: استخدم `Procfile` الموجود في جذر المشروع.

## إعداد Frontend Flutter

1. انتقل إلى مجلد `frontend/`:
   ```bash
   cd c:\مشاريعي\flasks\frontend
   ```
2. أحضر الاعتماديات:
   ```bash
   flutter pub get
   ```
3. شغّل التطبيق في المحاكي:
   ```bash
   flutter run
   ```
4. بناء APK للتحميل المباشر:
   ```bash
   flutter build apk --release
   ```

## ملاحظات مهمة

- احفظ صور التطبيق في:
  - `frontend/assets/alastora.png`
  - `frontend/assets/IMG-20241204-WA0031.jpg`
- الرمز السري الإداري الموحد:
  - `khaildsalman714094812`
- يمكن ربط واجهة Flutter بخادم Django عن طريق تعديل `baseUrl` في `frontend/lib/services/api_service.dart`.

## نشر رابط التثبيت من المتصفح

- بعد بناء الملف `app-release.apk`، يمكنك رفع الملف إلى أي استضافة ملفات أو خدمة سحابية.
- إن أردت نشر رابط تثبيت مباشر، استخدم صفحة التحميل الجاهزة `frontend/install.html` بعد رفع التطبيق.
- إذا رفعت APK و`install.html` إلى نفس المجلد على الاستضافة، سيكون الرابط المباشر جاهزاً للتحميل من المتصفح.
## حالة المشروع الآن

- Backend Django جاهز للعمل مع نماذج API أساسية.
- واجهة Flutter أولية وجاهزة للتطوير.
- تم تجهيز ملفات النشر والتعليمات.
