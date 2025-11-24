# Zain PyPOS V1.0 2026

A comprehensive Point of Sale (POS) system built with Django REST Framework and React, featuring modern Sci-Fi design, multi-language support, and advanced inventory management.

## 🌟 Features

- **Modern UI/UX**: Sci-Fi inspired design with Glassmorphism and Neumorphism effects
- **Multi-language**: Arabic (RTL), English, and French support
- **Advanced Inventory**: Multi-price products, variants, serial numbers, expiry dates
- **Complete POS**: Sales, purchases, returns, multi-payment methods
- **Accounting**: Double-entry bookkeeping, financial reports
- **User Management**: Role-based access control with granular permissions
- **Real-time Dashboard**: Interactive analytics and KPIs
- **Offline Support**: Progressive Web App capabilities
- **Audit Trail**: Complete logging of all transactions

## 🛠 Tech Stack

### Backend
- **Django 4.2** - Web framework
- **Django REST Framework** - API development
- **PostgreSQL** - Primary database
- **Redis** - Caching and message broker
- **Celery** - Background tasks

### Frontend
- **React 18** - UI framework
- **TypeScript** - Type safety
- **Material-UI** - Component library
- **Redux Toolkit** - State management
- **React Query** - Data fetching
- **React Router** - Navigation

### DevOps
- **Docker** - Containerization
- **PostgreSQL** - Database
- **Redis** - Cache/Message broker
- **Nginx** - Reverse proxy (production)

## 🚀 Quick Start

### التشغيل السريع (الطريقة الأسهل)

#### على Windows:
```cmd
run.bat
```

#### على Linux/Mac:
```bash
chmod +x run.sh
./run.sh
```

### Prerequisites
- Docker and Docker Compose
- Node.js 18+ (for local frontend development)
- Python 3.11+ (for local backend development)

### Development Setup

1. **Clone and navigate to the project:**
   ```bash
   cd "i:\ZAIN PYPOS V1.0 2026"
   ```

2. **Start all services with Docker Compose:**
   ```bash
   docker-compose up --build
   ```

   This will start:
   - PostgreSQL database (port 5432)
   - Redis cache (port 6379)
   - Django backend (port 8000)
   - React frontend (port 3000)
   - Celery worker and beat

3. **Access the application:**
   - Frontend: http://localhost:3000
   - Backend API: http://localhost:8000
   - Admin panel: http://localhost:8000/admin

### Local Development Setup

#### Backend Setup
```bash
cd backend

# Create virtual environment
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r ../requirements.txt

# Set environment variables
cp .env.example .env
# Edit .env with your database credentials

# Run migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Start development server
python manage.py runserver
```

#### Frontend Setup
```bash
cd frontend

# Install dependencies
npm install

# Start development server
npm start
```

## 📁 Project Structure

```
zain-pos/
├── backend/                 # Django backend
│   ├── zainpos/            # Main Django project
│   ├── accounts/           # User management & authentication
│   ├── inventory/          # Product & stock management
│   ├── sales/              # POS sales transactions
│   ├── purchases/          # Purchase orders & receipts
│   ├── accounting/         # Financial operations
│   ├── customers/          # CRM
│   ├── suppliers/          # Supplier management
│   ├── employees/          # HR operations
│   ├── reports/            # Reporting & analytics
│   ├── settings/           # System configuration
│   └── manage.py
├── frontend/                # React frontend
│   ├── public/
│   ├── src/
│   │   ├── components/     # Reusable UI components
│   │   ├── pages/          # Page components
│   │   ├── hooks/          # Custom React hooks
│   │   ├── services/       # API services
│   │   ├── store/          # Redux store
│   │   ├── theme/          # Material-UI theme
│   │   ├── locales/        # Internationalization
│   │   └── utils/          # Utility functions
│   └── package.json
├── docker/                  # Docker configurations
├── docs/                    # Documentation
├── docker-compose.yml       # Development environment
├── requirements.txt         # Python dependencies
└── README.md
```

## 🔧 Configuration

### Environment Variables

Create `.env` files in both backend and frontend directories:

#### Backend (.env)
```env
DEBUG=True
SECRET_KEY=your-secret-key
DB_NAME=zainpos
DB_USER=postgres
DB_PASSWORD=password
DB_HOST=localhost
DB_PORT=5432
REDIS_URL=redis://localhost:6379/0
ALLOWED_HOSTS=localhost,127.0.0.1
```

#### Frontend (.env)
```env
REACT_APP_API_URL=http://localhost:8000/api/v1
REACT_APP_WS_URL=ws://localhost:8000/ws
```

## 🧪 Testing

### Backend Tests
```bash
cd backend
python manage.py test
```

### Frontend Tests
```bash
cd frontend
npm test
```

## 📊 API Documentation

API documentation is available at `/api/docs/` when the backend is running.

## 🚢 Deployment

### Production Setup
1. Set `DEBUG=False` in Django settings
2. Configure production database
3. Set up SSL certificates
4. Configure reverse proxy (Nginx)
5. Set up monitoring and logging

### Docker Production
```bash
docker-compose -f docker-compose.prod.yml up --build
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests
5. Submit a pull request

## 📝 License

This project is proprietary software. All rights reserved.

## 📞 Support

For support and questions, please contact the development team.

---

## 📁 ملفات المشروع المهمة

- **`QUICK_START.md`** - دليل البدء السريع
- **`SETUP.md`** - تعليمات الإعداد المفصلة باللغة العربية
- **`TROUBLESHOOTING.md`** - حلول مشاكل استكشاف الأخطاء
- **`TECHNICAL_SPECIFICATION.md`** - المواصفات الفنية التفصيلية
- **`run.bat`** / **`run.sh`** - سكريبتات التشغيل السريع
- **`Makefile`** - أوامر مفيدة للتطوير
- **`docker-compose.yml`** - إعداد التطوير
- **`docker-compose.prod.yml`** - إعداد الإنتاج

## 🔧 أوامر مفيدة

```bash
# مراقبة التطبيق
make status          # حالة الخدمات
make logs           # السجلات
make health         # فحص الصحة

# إدارة قاعدة البيانات
make migrate        # تشغيل الهجرات
make createsuperuser # إنشاء مستخدم إدارة

# التنظيف
make clean          # مسح الحاويات والصور
make restart        # إعادة التشغيل
```

---

**Zain PyPOS V1.0 2026** - Building the future of retail management. 🚀