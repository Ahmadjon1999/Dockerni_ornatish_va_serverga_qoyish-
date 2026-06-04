FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install -r requirements.txt

COPY . .

EXPOSE 8000

#local uchun
# CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

#server uchun
CMD ["gunicorn", "config.wsgi:application", "--bind", "0.0.0.0:8000"]

# pip install gunicorn                                   - ornatib olamiz
# pip freeze > requirements.txt
# docker-compose up --build                              - image qaytada
#docker-compose exec web python manage.py migrate        - keyin migratsiya qilish shart
# docker-compose up                                       - va ishga tushurish
