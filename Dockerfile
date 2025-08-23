# Dockerfile
FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# системні залежності для psycopg2-binary (мінімальні)
RUN apt-get update -y && apt-get install -y --no-install-recommends \
    build-essential libpq-dev curl \
 && rm -rf /var/lib/apt/lists/*

COPY requirements.txt /app/
RUN pip install --upgrade pip && pip install -r requirements.txt

# Копіюємо код (пізніше у compose змонтуємо volume для dev)
COPY ./app /app

# За замовчуванням запускатимемо через команду у docker-compose
EXPOSE 8000
