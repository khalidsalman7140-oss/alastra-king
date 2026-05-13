# Flask App

تطبيق Flask بسيط مع صفحات متعددة.

## كيفية التشغيل محلياً

1. قم بتثبيت المتطلبات:
   ```
   pip install -r requirements.txt
   ```

2. شغل التطبيق:
   ```
   python app.py
   ```

## النشر على السحابة

يمكن نشر هذا التطبيق على منصات مثل Render أو Heroku.

### على Render:
1. ارفع الكود إلى GitHub.
2. أنشئ حساب على Render.com.
3. أنشئ Web Service جديد واربطه بـ GitHub repo.
4. حدد Python كلغة، وأضف الأمر: `gunicorn wsgi:app`

### على Heroku:
1. أنشئ Procfile:
   ```
   web: gunicorn wsgi:app
   ```
2. ارفع إلى GitHub واربط بـ Heroku.

## ملاحظة مهمة

تم إضافة هيكل مشروع جديد لخلفية Django وملف تخطيط واجهة Flutter في المجلدات:

- `backend/` يحتوي على مشروع Django أولي مع نماذج API أساسية.
- `frontend/` يحتوي على خطة واجهات وملف تعليمات وضع صور الشعار والصورة الشخصية.

هذا المشروع الحالي هو نقطة انطلاق لتطوير تطبيق "الأسطورة" Native مع لوحة إدارة وقاعدة بيانات سحابية.

## الملفات الجديدة

- `DEPLOYMENT.md`: خطوات نشر Backend وFrontend وجاهزية التطبيق.
- `Procfile`: لدعم تشغيل Backend باستخدام Heroku أو Render.
- `backend/`: مشروع Django قوي وواجهات API.
- `frontend/`: مشروع Flutter التأسيسي لتطبيق Native أندرويد.
