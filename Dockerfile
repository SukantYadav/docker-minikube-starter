# syntax=docker/dockerfile:1

FROM python:3.12-slim AS base
WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1             PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends             build-essential          && rm -rf /var/lib/apt/lists/*

COPY app/requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

COPY app /app

RUN useradd -m appuser
USER appuser

ENV PORT=8080 APP_ENV=dev
EXPOSE 8080

CMD ["python", "app.py"]
