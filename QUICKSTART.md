# 🚀 Быстрый старт

## 5 минут до запуска бота!

### 1️⃣ Получите токен

1. Откройте Telegram → [@BotFather](https://t.me/botfather)
2. Отправьте `/newbot`
3. Придумайте имя и username
4. **Скопируйте токен** (будет вида: `123:ABC...`)

### 2️⃣ Включите Business Mode

1. Отправьте `/mybots` → выберите бота
2. **Bot Settings** → **Business Mode** → **Turn on**
3. В Telegram Settings → Telegram Business добавьте бота

### 3️⃣ Запустите локально

```bash
# Скопируйте конфиг
cp config_example.ini config.ini

# Отредактируйте config.ini и вставьте:
# - TOKEN от BotFather
# - LANGUAGE = ru (русский)

# Установите зависимости
pip install -r requirements.txt

# Запустите!
python main.py
```

### 4️⃣ Или запустите в облаке

**Railway.app (1 клик):**

1. Откройте https://railway.app
2. "Deploy from GitHub"
3. Выберите `all-seeing-telegram-bot`
4. Добавьте переменные:
   - `TELEGRAM_TOKEN=ваш_токен`
   - `LANGUAGE=ru`

**Готово!** Бот работает 24/7 ☁️

---

## ✅ Проверка

Отправьте боту сообщение:
1. ✏️ Отредактируйте его → бот отправит старый текст
2. 🗑️ Удалите его → бот отправит удаленный текст
3. 📸 Отправьте фото → бот перенаправит его

---

## 🆘 Если не работает

```bash
# Убедитесь, что токен верный
# Проверьте, что Business Mode включен
# Посмотрите логи:
tail -f logs.txt
```

---

**Вопросы?** Откройте Issue на GitHub!
