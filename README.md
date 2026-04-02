# All-Seeing Telegram Bot 🔍

Мощный бот для отслеживания редактирования и удаления сообщений в Business аккаунтах Telegram. Получайте уведомления о всех изменениях и сохраняйте самоуничтожающиеся медиафайлы.

**English:** [README_EN.md](README_EN.md)

### 🚀 [БЫСТРЫЙ СТАРТ - 5 МИНУТ!](QUICKSTART.md)

---

## 🌟 Возможности

- ✅ **Отслеживание редактирования сообщений** - узнавайте, что было изменено
- ✅ **Отслеживание удаления сообщений** - сохраняйте удаленное содержимое
- ✅ **Обработка фотографий** - получайте все фотографии из Business чата
- ✅ **Определение новых пользователей** - узнавайте об активности новых контактов
- ✅ **Поддержка нескольких языков** - русский, английский и др.
- ✅ **Автоматическое развертывание** - на облачных сервисах (Railway, Render, Heroku)

---

## ⚙️ Требования

- Python 3.11+
- Telegram Premium (Business Account)
- API Token от BotFather
- API ID и API Hash (для pyrogram)

---

## 🚀 Быстрый старт (локально)

### 1. Клонируем репозиторий

```bash
git clone https://github.com/YOUR_USERNAME/all-seeing-telegram-bot.git
cd all-seeing-telegram-bot
```

### 2. Устанавливаем зависимости

```bash
pip install -r requirements.txt
```

### 3. Конфигурируем бота

Скопируйте `config_example.ini` в `config.ini`:

```ini
[telegram]
token = "ВАШ_TOKEN_ОТ_BOTFATHER"

[timezone]
name = "Europe/Moscow"

[settings]
language = "ru"
```

### 4. Запускаем бота

```bash
python main.py
```

---

## 🐳 Развертывание в Docker

### Локально:

```bash
docker-compose up --build
```

### На облачных сервисах:

#### Railway.app (рекомендуется)

1. Зайдите на [railway.app](https://railway.app)
2. Нажмите "New Project" → "Deploy from GitHub"
3. Выберите этот репозиторий
4. Добавьте переменные окружения:
   - `TELEGRAM_TOKEN` = Ваш токен
   - `TIMEZONE` = Ваша зона времени
   - `LANGUAGE` = `ru`

#### Render.com

1. Зайдите на [render.com](https://render.com)
2. Создайте новый "Web Service"
3. Подключите GitHub репозиторий
4. Environment: Python 3.11
5. Build command: `pip install -r requirements.txt`
6. Start command: `python main.py`

#### Heroku

```bash
heroku login
heroku create YOUR_APP_NAME
git push heroku main
```

---

## 📋 Конфигурация

### config.ini

```ini
[telegram]
token = "ВАШ_ТОКЕН"           # Получить у @BotFather
user_id = "ВАШ_ID"             # Ваш Telegram ID

[timezone]
name = "Europe/Moscow"          # Ваша временная зона

[settings]
language = "ru"                 # Язык: ru, en
```

---

## 📚 Установка бота в Business аккаунт

1. Откройте [@BotFather](https://t.me/botfather)
2. Отправьте `/mybots` → выберите вашего бота
3. Нажмите **Bot Settings** → **Business Mode** → **Turn on**
4. В Telegram Settings → Telegram Business → Chatbots добавьте вашего бота

---

## �️ Структура проекта

```
├── main.py                      # Основной файл бота
├── config.ini                   # Конфигурация (не загружается на GitHub)
├── config_example.ini           # Пример конфигурации
├── requirements.txt             # Зависимости Python
├── Dockerfile                   # Docker контейнер
├── docker-compose.yml           # Docker Compose
├── .github/workflows/deploy.yml # GitHub Actions CI/CD
├── languages/                   # Переводы
│   ├── en.py                   # Английский
│   └── ru.py                   # Русский
└── README.md                    # Этот файл
```

---

## 🔐 Секреты безопасности

**ВАЖНО:** Никогда не коммитьте `config.ini` с реальными токенами!

Используйте переменные окружения или GitHub Secrets:

```bash
# На облачном хостинге установите переменные:
export TELEGRAM_TOKEN="your_token"
export TELEGRAM_USER_ID="your_id"
```

---

## 📊 База данных

Бот использует SQLite для хранения:
- **messages.db** - все отслеженные сообщения
- **users.db** - информация о пользователях

Сообщения старше 30 дней автоматически удаляются.

---

## 🛠️ Разработка

### Добавить новый язык

1. Создайте файл `languages/XX.py`
2. Добавьте переводы в формате:

```python
EDITED_MESSAGE_FORMAT = (
    '<b>👤 ✏️ [ <a href="tg://user?id={user_id}">{user_fullname_escaped}</a> ]</b>\n'
    'Сообщение от {timestamp}\n\n'
    '<b>Изменено с:</b>\n'
    '<blockquote><code>{old_text}</code></blockquote>'
)
```

3. Установите язык в `config.ini`: `language = "XX"`

---

## ⚠️ Решение проблем

### Бот не получает сообщения

- Убедитесь, что Business Mode включен
- Проверьте, что бот добавлен в Business чат
- Проверьте токен в `config.ini`

### Ошибка "Conflict: terminated by other getUpdates"

```bash
# Убейте все процессы Python
pkill -f "python main.py"

# Запустите заново
python main.py
```

### База данных заблокирована

```bash
rm messages.db users.db
python main.py
```

---

## 📝 Лицензия

MIT License - смотрите [LICENSE](LICENSE) для деталей

---

## 🤝 Поддержка

Если у вас есть вопросы или нашли ошибку:

1. Откройте Issue на GitHub
2. Опишите проблему с логами
3. Укажите вашу версию Python и ОС

---

## 🌐 Автор

Разработано с ❤️ для Telegram Premium пользователей

---

**Последнее обновление:** Апрель 2026

```ini
token - Your Bot Token here

user_id - Your Telegram User ID here

name - Your timezone here

language - Your language here
```

#### Timezone Configuration

1. Find your timezone [here](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones).
2. Use the format `Region/City` (e.g., `Europe/London`) in your `config.ini` file.

---

### 🚀 Step 4: Install and Run

1. Clone the repository to your local machine:

```bash
git clone https://github.com/Pfauberg/all-seeing-Telegram-bot
```

2. Navigate to the project directory:

```bash
cd all-seeing-Telegram-bot
```

3. Install the required dependencies:

```bash
pip install -r requirements.txt
```

4. Run the bot:

```bash
python main.py
```

---

## 🌐 Language Support

To add a new language:

1. Use an existing file in the `languages/` directory (e.g., `en.py` or `ru.py`) as a template or create your own file.
2. Update the `language` parameter in `config.ini` (e.g., \`language = "en").

---

## 📩 Examples of Bot Notifications

### New User Alert

```plaintext
👤 [JOHN]
ID: 123123123
```

### Edited Message Notification

```plaintext
✏️ [JOHN] 123123123
Message from 24/12/24 22:03

Changed from:
"QWERTY"

To:
"123456"
```

### Deleted Message Notification

```plaintext
🗑️ [JOHN] 123123123
Message from 24/12/24 22:03

Deleted:
"123456"
```

---
