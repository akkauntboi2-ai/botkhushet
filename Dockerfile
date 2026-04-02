FROM python:3.11-slim

WORKDIR /app

# Переменные окружения
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

# Копируем файлы проекта
COPY requirements.txt .
COPY config.ini .
COPY main.py .
COPY languages/ ./languages/

# Устанавливаем зависимости
RUN pip install --no-cache-dir -r requirements.txt

# Healthcheck (опционально)
HEALTHCHECK --interval=30s --timeout=3s --start-period=40s --retries=3 \
    CMD python -c "import sys; sys.exit(0)"

# Запускаем бота
CMD ["python", "main.py"]
