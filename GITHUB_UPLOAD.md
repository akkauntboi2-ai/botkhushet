# 📤 Инструкция загрузки на GitHub

## Шаг 1: Установите Git

1. Скачайте Git с https://git-scm.com/download/win
2. Запустите установщик и выберите опции по умолчанию
3. Перезагрузитесь

## Шаг 2: Откройте PowerShell в папке проекта

```powershell
cd "c:\Users\asaid\OneDrive\Desktop\all-seeing-Telegram-bot-main"
```

## Шаг 3: Инициализируйте Git репозиторий

```bash
git init
git config user.name "akkauntboi2-ai"
git config user.email "your_email@example.com"
```

## Шаг 4: Добавьте все файлы

```bash
git add .
git status
```

## Шаг 5: Первый коммит

```bash
git commit -m "Initial commit: All-Seeing Telegram Bot with Russian language support and cloud deployment"
```

## Шаг 6: Добавьте удаленный репозиторий

```bash
git remote add origin https://github.com/akkauntboi2-ai/botkhushet.git
```

## Шаг 7: Загрузите на GitHub

```bash
git branch -M main
git push -u origin main
```

## ⚠️ Если GitHub требует пароль:

1. Генерируйте Personal Access Token:
   - Откройте https://github.com/settings/tokens
   - Нажмите "Generate new token (classic)"
   - Выберите scopes: `repo`, `admin:repo_hook`
   - Скопируйте токен

2. При запросе пароля вставьте токен вместо пароля

## 🎉 Готово!

Ваш код загружен на GitHub!

Теперь можете:
- Развертывать на Railway.app (Connect GitHub repo)
- Развертывать на Render.com (Connect GitHub repo)
- Автоматически обновлять через CI/CD

---

**Если возникли ошибки:**

```bash
# Проверить статус
git status

# Посмотреть лог
git log

# Удалить удаленный репозиторий и добавить заново
git remote remove origin
git remote add origin https://github.com/akkauntboi2-ai/botkhushet.git

# Форсировать загрузку
git push -u origin main --force
```
