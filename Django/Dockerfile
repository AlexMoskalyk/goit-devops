FROM python:3.11-slim

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1

# залежності OS
RUN apt-get update && apt-get install -y build-essential libpq-dev && rm -rf /var/lib/apt/lists/*

# копіюй requirements.txt якщо маєш; інакше поставимо мінімум
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r requirements.txt || pip install --no-cache-dir django gunicorn psycopg2-binary

# копіюй код
COPY . /app

# порт
EXPOSE 8000

# міграції та запуск
CMD ["/bin/sh","-c","python manage.py migrate && python manage.py collectstatic --noinput || true && gunicorn app.wsgi:application --bind 0.0.0.0:8000"]
