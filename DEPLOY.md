# 📤 Инструкция: Загрузка на GitHub

## Шаг 1: Установите Git

**Windows:**
1. Скачайте с https://git-scm.com/download/win
2. Установите с настройками по умолчанию

**macOS:**
```bash
brew install git
```

**Linux:**
```bash
sudo apt-get install git
```

## Шаг 2: Создайте репозиторий на GitHub

1. Откройте https://github.com/new
2. Создайте новый репозиторий с именем `all-seeing-telegram-bot`
3. **НЕ** инициализируйте с README (репозиторий должен быть пустой)
4. Скопируйте URL репозитория (будет вида: `https://github.com/YOUR_USERNAME/all-seeing-telegram-bot.git`)

## Шаг 3: Загрузите код

Откройте PowerShell/Terminal в папке проекта:

```bash
# Инициализируем репозиторий
git init

# Добавляем все файлы (кроме .gitignore)
git add .

# Проверяем статус
git status

# Первый коммит
git commit -m "Initial commit: All-seeing Telegram bot with Russian support"

# Добавляем удаленный репозиторий
git remote add origin https://github.com/YOUR_USERNAME/all-seeing-telegram-bot.git

# Переименовываем ветку в main (опционально)
git branch -M main

# Загружаем на GitHub
git push -u origin main
```

## Шаг 4: Скройте конфиденциальные данные

Конфигурация (`config.ini`) уже в `.gitignore`, но добавьте в GitHub Secrets:

1. Откройте репозиторий на GitHub
2. Settings → Secrets and variables → Actions
3. Нажмите "New repository secret"
4. Добавьте:
   - `TELEGRAM_TOKEN` = ваш токен
   - `TELEGRAM_USER_ID` = ваш ID

## Шаг 5: Развертывание на облачном сервисе

### Railway.app (рекомендуется - бесплатно)

1. Откройте https://railway.app
2. Нажмите "Deploy from GitHub"
3. Авторизуйтесь через GitHub
4. Выберите ваш репозиторий `all-seeing-telegram-bot`
5. Railway автоматически обнаружит Python
6. Перейдите в Variables и добавьте:
   ```
   TELEGRAM_TOKEN=your_token_here
   TELEGRAM_USER_ID=your_id_here
   LANGUAGE=ru
   ```

### Render.com

1. Откройте https://render.com
2. "New +" → "Web Service"
3. Подключите GitHub репозиторий
4. Runtime: Python 3.11
5. Build command: `pip install -r requirements.txt`
6. Start command: `python main.py`
7. Добавьте переменные окружения

## Готово! 🎉

Ваш бот теперь:
- ✅ На GitHub
- ✅ Автоматически развертывается
- ✅ Работает 24/7 в облаке
- ✅ Получает обновления из GitHub

Проверьте логи развертывания на сайте хостинга!
