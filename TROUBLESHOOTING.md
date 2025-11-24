# 🔧 استكشاف الأخطاء - Zain PyPOS V1.0 2026

## فهرس المشاكل الشائعة

### [1. مشاكل Docker](#1-مشاكل-docker)
### [2. مشاكل قاعدة البيانات](#2-مشاكل-قاعدة-البيانات)
### [3. مشاكل الباك إند (Django)](#3-مشاكل-الباك-إند-django)
### [4. مشاكل الفرونت إند (React)](#4-مشاكل-الفرونت-إند-react)
### [5. مشاكل الشبكة والمنافذ](#5-مشاكل-الشبكة-والمنافذ)
### [6. مشاكل الأداء](#6-مشاكل-الأداء)
### [7. مشاكل النشر](#7-مشاكل-النشر)

---

## 1. مشاكل Docker

### ❌ "Docker is not installed"
**الأعراض:**
```
'Docker' is not recognized as an internal or external command
```

**الحلول:**
1. **تثبيت Docker Desktop**:
   - Windows: https://www.docker.com/products/docker-desktop
   - Linux: `sudo apt install docker.io docker-compose`
   - macOS: `brew install --cask docker`

2. **التأكد من التشغيل**:
   ```bash
   docker --version
   docker-compose --version
   ```

3. **إعادة تشغيل Docker Desktop**

### ❌ "Permission denied" أو "Cannot connect to Docker daemon"
**الحلول:**
1. **Windows**: تشغيل Command Prompt كمدير
2. **Linux**: إضافة المستخدم لمجموعة docker
   ```bash
   sudo usermod -aG docker $USER
   # ثم أعد تسجيل الدخول
   ```

### ❌ "Port already in use"
**الحلول:**
```bash
# فحص المنافذ المستخدمة
netstat -tulpn | grep :3000
netstat -tulpn | grep :8000
netstat -tulpn | grep :5432
netstat -tulpn | grep :6379

# إيقاف الخدمات المستخدمة للمنافذ
docker-compose down
```

### ❌ "Build failed" أثناء البناء
**الحلول:**
```bash
# تنظيف وإعادة البناء
docker-compose down -v
docker system prune -f
docker-compose up --build --force-recreate
```

---

## 2. مشاكل قاعدة البيانات

### ❌ "Connection refused" أو "could not connect to server"
**الحلول:**
1. **التأكد من تشغيل PostgreSQL**:
   ```bash
   docker-compose ps
   ```

2. **انتظار بدء الخدمة**:
   ```bash
   # انتظر 30 ثانية بعد docker-compose up
   sleep 30
   ```

3. **فحص السجلات**:
   ```bash
   docker-compose logs db
   ```

4. **إعادة إنشاء قاعدة البيانات**:
   ```bash
   docker-compose down -v
   docker-compose up -d db
   ```

### ❌ "relation does not exist" أو "no such table"
**الحلول:**
```bash
# تشغيل الهجرات
docker-compose exec backend python manage.py migrate

# أو إعادة إنشاء قاعدة البيانات
docker-compose exec backend python manage.py migrate --run-syncdb
```

### ❌ "FATAL: password authentication failed"
**التحقق من ملف .env**:
```env
DB_USER=postgres
DB_PASSWORD=password
```

---

## 3. مشاكل الباك إند (Django)

### ❌ "ModuleNotFoundError" أو "ImportError"
**الحلول:**
```bash
# إعادة تثبيت المتطلبات
docker-compose exec backend pip install -r requirements.txt

# أو إعادة بناء الحاوي
docker-compose up --build backend
```

### ❌ "DisallowedHost" أو "Invalid HTTP_HOST header"
**التحقق من ALLOWED_HOSTS في .env**:
```env
ALLOWED_HOSTS=localhost,127.0.0.1,backend
```

### ❌ "CSRF verification failed"
**الحلول:**
1. **في التطوير**: أضف `localhost:3000` لـ CORS_ALLOWED_ORIGINS
2. **في الإنتاج**: تأكد من HTTPS و CSRF settings

### ❌ "Database connection timed out"
**زيادة timeout في settings**:
```python
DATABASES = {
    'default': {
        'CONN_MAX_AGE': 60,
        'OPTIONS': {
            'connect_timeout': 10,
        }
    }
}
```

---

## 4. مشاكل الفرونت إند (React)

### ❌ "Failed to compile" أو "Module not found"
**الحلول:**
```bash
# إعادة تثبيت المتطلبات
docker-compose exec frontend npm install

# مسح cache
docker-compose exec frontend npm cache clean --force
```

### ❌ "Cannot connect to the server"
**التحقق من REACT_APP_API_URL**:
```env
REACT_APP_API_URL=http://localhost:8000/api/v1
```

### ❌ "Network Error" في API calls
**الحلول:**
1. **فحص اتصال الباك إند**:
   ```bash
   curl http://localhost:8000/health/
   ```

2. **فحص CORS settings**:
   ```python
   CORS_ALLOWED_ORIGINS = [
       "http://localhost:3000",
   ]
   ```

### ❌ "White screen" أو لا يظهر المحتوى
**الحلول:**
1. **فحص console في المتصفح** (F12)
2. **فحص السجلات**:
   ```bash
   docker-compose logs frontend
   ```

---

## 5. مشاكل الشبكة والمنافذ

### ❌ "Connection refused" على localhost
**الحلول:**
1. **فحص حالة الخدمات**:
   ```bash
   docker-compose ps
   ```

2. **فحص المنافذ**:
   ```bash
   # Windows
   netstat -ano | findstr :3000

   # Linux/Mac
   lsof -i :3000
   ```

3. **تغيير المنافذ في docker-compose.yml**:
   ```yaml
   ports:
     - "3001:3000"  # غير 3000 إلى 3001
   ```

### ❌ "ERR_NETWORK_CHANGED" في المتصفح
**الحلول:**
1. **Hard refresh**: Ctrl+F5
2. **مسح cache المتصفح**
3. **إعادة تشغيل Docker containers**

---

## 6. مشاكل الأداء

### ❌ "Slow loading" أو "Timeout"
**الحلول:**
1. **زيادة موارد Docker**:
   - Docker Desktop → Settings → Resources

2. **تحسين Django settings**:
   ```python
   # settings.py
   USE_TZ = False  # للتطوير فقط
   ```

3. **فحص Redis**:
   ```bash
   docker-compose exec redis redis-cli ping
   ```

### ❌ "Memory usage high"
**الحلول:**
```bash
# فحص استخدام الذاكرة
docker stats

# إعادة تشغيل الخدمات
docker-compose restart
```

---

## 7. مشاكل النشر

### ❌ "SSL certificate error"
**للإنتاج:**
1. **الحصول على شهادة SSL** (Let's Encrypt)
2. **تحديث nginx.conf** مع المسارات الصحيحة
3. **تعيين SECURE_SSL_REDIRECT = True**

### ❌ "Static files not loading"
**الحلول:**
```bash
# جمع الملفات الثابتة
docker-compose exec backend python manage.py collectstatic --noinput

# فحص مجلد staticfiles
ls -la backend/staticfiles/
```

### ❌ "502 Bad Gateway" في Nginx
**الحلول:**
1. **فحص upstream servers**:
   ```bash
   docker-compose ps
   ```

2. **فحص nginx config**:
   ```bash
   docker-compose exec nginx nginx -t
   ```

---

## 🔧 أدوات التشخيص

### فحص شامل للنظام
```bash
# حالة جميع الخدمات
make status

# فحص الصحة
make health

# السجلات الأخيرة
docker-compose logs --tail=100
```

### تشخيص قاعدة البيانات
```bash
# اختبار الاتصال
docker-compose exec backend python manage.py dbshell

# فحص الهجرات
docker-compose exec backend python manage.py showmigrations
```

### تشخيص الشبكة
```bash
# فحص الاتصال بين الحاويات
docker-compose exec backend curl http://frontend:80
docker-compose exec frontend curl http://backend:8000/health/
```

---

## 📞 الحصول على المساعدة

### قبل طلب المساعدة:
1. **جمع المعلومات**:
   ```bash
   docker-compose ps
   docker-compose logs
   docker --version
   ```

2. **وصف المشكلة بدقة**:
   - ما الذي تحاول فعله؟
   - ما الخطأ الذي تظهر؟
   - متى بدأت المشكلة؟
   - ما الذي غيرته مؤخراً؟

### الموارد المفيدة:
- [Docker Documentation](https://docs.docker.com/)
- [Django Documentation](https://docs.djangoproject.com/)
- [React Documentation](https://reactjs.org/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)

---

## 🚀 إعادة تعيين النظام

**تحذير: سيحذف هذا جميع البيانات!**

```bash
# إيقاف ومسح كل شيء
docker-compose down -v --rmi all

# مسح الصور و Cache
docker system prune -a -f

# إعادة البدء من الصفر
docker-compose up --build
```

---

*إذا استمرت المشكلة، يرجى تقديم تفاصيل الخطأ والسجلات في طلب المساعدة.*