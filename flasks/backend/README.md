# Legend Backend (الأسطورة)

هيكل Backend أولي لتطبيق "الأسطورة للدعاية والإعلان".

## مكونات المشروع

- `legend_backend/`: إعدادات مشروع Django.
- `core/`: تطبيق Django يحتوي على النماذج الأساسية، API، وإعدادات لوحة الإدارة.
- `requirements.txt`: تبعيات Python اللازمة.

## الموديلات الأساسية

- `Client`: بيانات المستخدم، البريد، التوكين للحفظ التلقائي.
- `Message`: سجل المحادثات مع الوكيل والإدارة.
- `Order`: طلبات العملاء وحالاتها.
- `Announcement`: إعلانات فورية تظهر في التطبيق.
- `FeedPost`: منشورات يومية وقصص.
- `Subscription`: نظام الاشتراكات.
- `VendorSpace`: حجز أماكن التجار.
- `AppSetting`: إعدادات ديناميكية لحفظ النصوص والأسعار.

## واجهات API المقترحة

- `/api/clients/`
- `/api/messages/`
- `/api/orders/`
- `/api/announcements/`
- `/api/feed-posts/`
- `/api/subscriptions/`
- `/api/vendor-spaces/`
- `/api/app-settings/`

## خطوات التشغيل

1. إنشاء بيئة افتراضية:
   ```bash
   python -m venv venv
   .\venv\Scripts\activate
   ```
2. تثبيت التبعيات:
   ```bash
   pip install -r requirements.txt
   ```
3. تنفيذ الترحيلات:
   ```bash
   python manage.py migrate
   ```
4. إنشاء مستخدم مدير:
   ```bash
   python manage.py createsuperuser
   ```
5. تشغيل الخادم:
   ```bash
   python manage.py runserver
   ```

## ملاحظات التنفيذ التالية

- ربط Gemini API في `core/ai_agent.py` باستخدام Function Calling.
- تنفيذ إشعارات Firebase Cloud Messaging.
- ربط البيانات اللحظية في `core/firebase.py` مع Firestore.
- إنشاء واجهة إدارة Native أو Flutter لعرض الإعلانات والمشاركات.
- بناء نظام التسجيل الذكي وتسجيل البريد لمرة واحدة.

## نشر وتوزيع

- استخدم `../Procfile` لتشغيل المشروع على Heroku أو Render.
- راجع `../DEPLOYMENT.md` للحصول على خطوات نشر Backend وFrontend.
