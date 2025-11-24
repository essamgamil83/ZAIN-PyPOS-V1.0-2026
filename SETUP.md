# دليل التشغيل والإعداد - Zain PyPOS V1.0 2026

## 📋 متطلبات النظام

### المتطلبات الأساسية
- **Docker & Docker Compose** (الطريقة الموصى بها)
- **Python 3.11+** (للتطوير المحلي)
- **Node.js 18+** (للتطوير المحلي)
- **PostgreSQL 15+** (للتطوير المحلي)
- **Redis 7+** (للتطوير المحلي)
- **Git** (لإدارة النسخ)

### متطلبات الأجهزة
- **RAM**: 4GB على الأقل (8GB موصى به)
- **مساحة القرص**: 5GB على الأقل
- **معالج**: Intel i3 أو AMD معادل أو أعلى

---

## 🚀 طرق التشغيل

### الطريقة الأولى: Docker (الأسهل والموصى به)

#### 1. تثبيت Docker
```bash
# تحميل Docker Desktop من الموقع الرسمي
# https://www.docker.com/products/docker-desktop
```

#### 2. تشغيل المشروع
```bash
# انتقل إلى مجلد المشروع
cd "i:\ZAIN PYPOS V1.0 2026"

# تشغيل جميع الخدمات
docker-compose up --build
```

#### 3. الوصول للتطبيق
- **الواجهة الأمامية**: http://localhost:3000
- **API الخلفي**: http://localhost:8000
- **لوحة الإدارة**: http://localhost:8000/admin

#### 4. إيقاف التشغيل
```bash
# Ctrl+C للإيقاف أو
docker-compose down
```

### الطريقة الثانية: التطوير المحلي

#### إعداد قاعدة البيانات
```bash
# تثبيت PostgreSQL
# إنشاء قاعدة بيانات جديدة باسم 'zainpos'
# إنشاء مستخدم 'postgres' مع كلمة مرور 'password'
```

#### إعداد Redis
```bash
# تثبيت Redis
# تشغيل Redis server على المنفذ 6379
```

#### إعداد الباك إند (Django)
```bash
# انتقل إلى مجلد الباك إند
cd backend

# إنشاء البيئة الافتراضية
python -m venv venv

# تفعيل البيئة الافتراضية
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# تثبيت المتطلبات
pip install -r ../requirements.txt

# نسخ ملف البيئة
copy .env.example .env

# تحرير ملف .env حسب إعداداتك

# تشغيل الهجرات
python manage.py migrate

# إنشاء مستخدم إدارة
python manage.py createsuperuser

# تشغيل الخادم
python manage.py runserver
```

#### إعداد الفرونت إند (React)
```bash
# في نافذة جديدة، انتقل إلى مجلد الفرونت إند
cd frontend

# تثبيت المتطلبات
npm install

# نسخ ملف البيئة
copy .env.example .env

# تشغيل الخادم
npm start
```

---

## 🔧 إعدادات البيئة

### ملف .env للباك إند
```env
DEBUG=True
SECRET_KEY=your-secret-key-here
DB_NAME=zainpos
DB_USER=postgres
DB_PASSWORD=your-password
DB_HOST=localhost
DB_PORT=5432
REDIS_URL=redis://localhost:6379/0
ALLOWED_HOSTS=localhost,127.0.0.1
```

### ملف .env للفرونت إند
```env
REACT_APP_API_URL=http://localhost:8000/api/v1
REACT_APP_DEBUG=true
```

---

## 🧪 الاختبار والتحقق

### اختبار الباك إند
```bash
cd backend
python manage.py test
```

### اختبار الفرونت إند
```bash
cd frontend
npm test
```

### اختبار API
```bash
# اختبار نقطة نهاية API
curl http://localhost:8000/api/v1/
```

---

## 🔍 استكشاف الأخطاء

### مشاكل شائعة وحلولها

#### 1. خطأ في قاعدة البيانات
```
Error: connection to server at "localhost" (127.0.0.1), port 5432 failed
```
**الحل:**
- تأكد من تشغيل PostgreSQL
- تحقق من إعدادات الاتصال في .env
- إنشاء قاعدة البيانات يدوياً

#### 2. خطأ في Redis
```
Error: ConnectionError: Error 61 connecting to localhost:6379
```
**الحل:**
- تشغيل Redis server
- التحقق من المنفذ 6379
- تحديث REDIS_URL في .env

#### 3. خطأ في Node.js
```
Error: ENOENT: no such file or directory, open 'package.json'
```
**الحل:**
- تشغيل `npm install` في مجلد frontend
- التأكد من وجود جميع الملفات

#### 4. خطأ في Python dependencies
```
ModuleNotFoundError: No module named 'django'
```
**الحل:**
- تفعيل البيئة الافتراضية
- تشغيل `pip install -r requirements.txt`

#### 5. خطأ في Docker
```
ERROR: Couldn't connect to Docker daemon
```
**الحل:**
- تشغيل Docker Desktop
- إعادة تشغيل Docker daemon
- التحقق من صلاحيات المستخدم

---

## 📊 مراقبة النظام

### مراقبة Docker
```bash
# عرض حالة الحاويات
docker-compose ps

# عرض السجلات
docker-compose logs [service_name]

# مراقبة الموارد
docker stats
```

### مراقبة التطبيق
- **Django Admin**: http://localhost:8000/admin
- **API Documentation**: http://localhost:8000/api/docs/
- **React DevTools**: في المتصفح

---

## 🚀 النشر في الإنتاج

### إعداد الإنتاج
1. تعيين `DEBUG=False` في Django
2. إعداد SSL certificates
3. تكوين Nginx كـ reverse proxy
4. إعداد monitoring و logging
5. نسخ احتياطي لقاعدة البيانات

### أوامر النشر
```bash
# بناء للإنتاج
docker-compose -f docker-compose.prod.yml up --build

# تشغيل النسخ الاحتياطي
docker exec zainpos_db pg_dump -U postgres zainpos > backup.sql
```

---

## 📞 الدعم والمساعدة

### الموارد المفيدة
- [Django Documentation](https://docs.djangoproject.com/)
- [React Documentation](https://reactjs.org/)
- [Docker Documentation](https://docs.docker.com/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)

### استكشاف الأخطاء المتقدم
- فحص ملفات السجل في مجلد `logs/`
- استخدام Django Debug Toolbar
- مراقبة أداء قاعدة البيانات
- فحص اتصال الشبكة

---

## ✅ قائمة التحقق من التشغيل

- [ ] Docker مثبت ويعمل
- [ ] جميع الخدمات تعمل (`docker-compose ps`)
- [ ] قاعدة البيانات متصلة
- [ ] Redis متصل
- [ ] الباك إند يعمل على المنفذ 8000
- [ ] الفرونت إند يعمل على المنفذ 3000
- [ ] يمكن الوصول للواجهة الأمامية
- [ ] تسجيل الدخول يعمل
- [ ] API endpoints تستجيب

**تهانينا! 🎉 النظام جاهز للاستخدام**