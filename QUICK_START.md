# 🚀 البدء السريع - Zain PyPOS V1.0 2026

## التشغيل السريع (أسهل طريقة)

### على Windows:
```cmd
# انقر مرتين على ملف run.bat
run.bat
```

### على Linux/Mac:
```bash
# اجعل الملف قابل للتنفيذ (مرة واحدة فقط)
chmod +x run.sh

# شغل التطبيق
./run.sh
```

**هذا كل شيء!** سيتم تشغيل التطبيق تلقائياً وسيفتح المتصفح.

---

## 🔍 ما يحدث خلف الكواليس

عند تشغيل `run.bat` أو `run.sh`:

1. ✅ **فحص Docker**: التأكد من وجود Docker
2. 🛑 **إيقاف الخدمات القديمة**: تنظيف أي حاويات سابقة
3. 🏗️ **البناء**: بناء جميع الحاويات (قد يستغرق دقائق)
4. 🚀 **التشغيل**: تشغيل الخدمات في الخلفية
5. 🌐 **فتح المتصفح**: فتح http://localhost:3000 تلقائياً

---

## 📍 روابط الوصول

بعد التشغيل، يمكنك الوصول إلى:

- **🏪 الواجهة الأمامية**: http://localhost:3000
- **🔧 API الخلفي**: http://localhost:8000
- **👨‍💼 لوحة الإدارة**: http://localhost:8000/admin
- **❤️ فحص الصحة**: http://localhost:8000/health

---

## 🛠️ أوامر مفيدة

### مراقبة التطبيق:
```bash
# عرض حالة الخدمات
docker-compose ps

# عرض السجلات
docker-compose logs -f

# إعادة التشغيل
docker-compose restart
```

### إيقاف التطبيق:
```bash
docker-compose down
```

### تنظيف كل شيء:
```bash
# إيقاف ومسح الحاويات
docker-compose down -v

# مسح الصور (اختياري)
docker system prune -a
```

---

## ⚠️ استكشاف الأخطاء

### المشكلة: "Docker is not installed"
**الحل**: قم بتثبيت Docker Desktop من https://www.docker.com/products/docker-desktop

### المشكلة: "Port already in use"
**الحل**:
```bash
# أوقف الخدمات الأخرى التي تستخدم المنافذ 3000 أو 8000
docker-compose down
```

### المشكلة: "Build failed"
**الحل**:
```bash
# نظف وأعد البناء
docker-compose down -v
docker-compose up --build --force-recreate
```

### المشكلة: "Cannot connect to database"
**الحل**: انتظر دقيقة إضافية حتى تبدأ قاعدة البيانات

---

## 🔄 إعادة التشغيل السريع

إذا كان التطبيق يعمل مسبقاً:

```bash
# إعادة التشغيل السريع
docker-compose restart

# أو إعادة البناء إذا غيرت الكود
docker-compose up --build -d
```

---

## 📱 أول استخدام

1. **افتح المتصفح**: http://localhost:3000
2. **إنشاء مستخدم إدارة**:
   ```bash
   docker-compose exec backend python manage.py createsuperuser
   ```
3. **تسجيل الدخول** باستخدام بيانات المستخدم الجديد
4. **استكشف النظام**!

---

## 🎯 التالي

بعد تشغيل النظام بنجاح:
- [ ] تعرف على واجهة المستخدم
- [ ] أضف بعض المنتجات في المخزون
- [ ] جرب عملية بيع تجريبية
- [ ] استكشف التقارير

**استمتع باستخدام Zain PyPOS! 🎉**