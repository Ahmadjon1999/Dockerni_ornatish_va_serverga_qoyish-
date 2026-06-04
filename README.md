# Blog API

Django Rest Framework yordamida yozilgan Token autentifikatsiyali Blog API tizimi.

## O'rnatish bosqichlari

### 1. Reponi clone qiling
git clone <github_link>
cd rest_frame

### 2. Virtual environment
python -m venv .venv
.venv\Scripts\activate

### 3. Kutubxonalarni o'rnating
pip install -r requirements.txt

### 4. .env fayl yarating
Quyidagi .env namunasidan foydalaning

### 5. Migratsiya
python manage.py migrate

### 6. Serverni ishga tushiring
python manage.py runserver

## .env namunasi
SECRET_KEY=your-secret-key
DEBUG=True
ALLOWED_HOSTS=127.0.0.1,localhost

## API Endpointlar

### Auth
| URL | Method | Tavsif | Token kerakmi |
|-----|--------|--------|---------------|
| /signup/ | GET | Ro'yxatdan o'tish sahifasi | Yo'q |
| /signup/ | POST | Ro'yxatdan o'tish | Yo'q |
| /signin/ | GET | Login sahifasi | Yo'q |
| /signin/ | POST | Login | Yo'q |
| /signOut/ | POST | Logout | Ha |
| /profile/ | GET | Profil ma'lumotlari | Ha |
| /profile_update/ | GET | Yangilash sahifasi | Ha |
| /profile_update/ | PATCH | Profilni yangilash | Ha |

### Post
| URL | Method | Tavsif | Token kerakmi |
|-----|--------|--------|---------------|
| /post_list/ | GET | Barcha postlar | Yo'q |
| /post_list/ | POST | Post yaratish | Ha |
| /post_detail/<pk>/ | GET | Post detail | Yo'q |
| /post_detail/<pk>/ | PATCH | Postni yangilash | Ha (owner) |
| /post_detail/<pk>/ | DELETE | Postni o'chirish | Ha (owner) |
| /post_search/ | GET | Qidirish | Yo'q |

### Comment
| URL | Method | Tavsif | Token kerakmi |
|-----|--------|--------|---------------|
| /comments/ | GET | Barcha izohlar | Yo'q |
| /comments/<pk>/ | POST | Izoh yaratish | Ha |
| /comments/<pk>/ | GET | Izoh detail | Yo'q |
| /comments/<pk>/ | PATCH | Izohni yangilash | Ha (owner) |
| /comments/<pk>/ | DELETE | Izohni o'chirish | Ha (owner) |

### Like
| URL | Method | Tavsif | Token kerakmi |
|-----|--------|--------|---------------|
| /like/<pk>/ | POST | Like bosish/olib tashlash | Ha |

## Qidiruv
| Parametr | Misol | Tavsif |
|----------|-------|--------|
| search | /post_search/?search=fantasy | Title, content, category bo'yicha |
| category | /post_search/?category=fiction | Category nomi bo'yicha |
| ordering | /post_search/?ordering=create_at | Sana bo'yicha tartiblash |


# DOCKER - LOYIHANI ISHGA TUSHIRISH

## 1. O'rnatishlar
- [ ] Docker Desktop o'rnatish (docker.com)
- [ ] WSL yangilash: wsl --update --web-download

## 2. Kutubxonalar
- [ ] pip install gunicorn
- [ ] pip install psycopg2-binary
- [ ] pip freeze > requirements.txt

## 3. Loyiha papkasida fayllar yaratish

### Dockerfile
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt

COPY . .

EXPOSE 8000

# Local uchun:
# CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

# Production uchun:
CMD ["gunicorn", "config.wsgi:application", "--bind", "0.0.0.0:8000"]


### .dockerignore
.venv/
__pycache__/
*.pyc
.env
db.sqlite3
media/*
!media/.gitkeep


### docker-compose.yml
version: '3.8'

services:
  web:
    build: .
    ports:
      - "8000:8000"
    env_file:
      - .env
    depends_on:
      - db

  db:
    image: postgres:15
    environment:
      POSTGRES_DB: mydb
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: mypassword
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:


### .env
SECRET_KEY=your-secret-key
DEBUG=False
ALLOWED_HOSTS=127.0.0.1,localhost

DB_NAME=mydb
DB_USER=postgres
DB_PASSWORD=mypassword
DB_HOST=db
DB_PORT=5432


## 4. Ishga tushirish
- [ ] docker-compose up --build
- [ ] docker-compose exec web python manage.py migrate

## 5. Ubuntu serverda
- [ ] sudo apt install docker.io
- [ ] sudo apt install docker-compose
- [ ] git clone <link>
- [ ] .env fayl yaratish - nano .env
- [ ] docker-compose up --build
- [ ] docker-compose exec web python manage.py migrate
- [ ] docker-compose exec web python manage.py createsuperuser
