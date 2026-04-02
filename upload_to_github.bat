@echo off
REM All-Seeing Telegram Bot - GitHub Upload Script
REM Этот скрипт загружает проект на GitHub

cd /d "c:\Users\asaid\OneDrive\Desktop\all-seeing-Telegram-bot-main"

echo ========================================
echo All-Seeing Telegram Bot - GitHub Upload
echo ========================================
echo.

REM Проверяем Git
git --version
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Git не найден! Перезагрузитесь после установки Git.
    pause
    exit /b 1
)

echo.
echo Инициализируем Git репозиторий...
git init

echo.
echo Устанавливаем конфигурацию Git...
git config user.name "akkauntboi2-ai"
git config user.email "akkauntboi2ai@example.com"

echo.
echo Добавляем все файлы...
git add .

echo.
echo Статус Git:
git status

echo.
echo Создаем первый коммит...
git commit -m "Initial commit: All-Seeing Telegram Bot with Russian language support and cloud deployment"

echo.
echo Добавляем удаленный репозиторий...
git remote add origin https://github.com/akkauntboi2-ai/botkhushet.git

echo.
echo Переименовываем ветку на main...
git branch -M main

echo.
echo Загружаем на GitHub...
echo.
echo ВАЖНО: Когда будет запрос на пароль, используйте Personal Access Token!
echo Получить токен: https://github.com/settings/tokens
echo.
git push -u origin main

echo.
echo ========================================
echo Готово! Код загружен на GitHub!
echo ========================================
echo.
echo Репозиторий: https://github.com/akkauntboi2-ai/botkhushet
echo.
pause
