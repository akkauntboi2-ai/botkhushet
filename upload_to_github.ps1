#!/usr/bin/env pwsh
# All-Seeing Telegram Bot - GitHub Upload Script

Write-Host "========================================" -ForegroundColor Green
Write-Host "All-Seeing Telegram Bot - GitHub Upload" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Переходим в папку проекта
Set-Location "c:\Users\asaid\OneDrive\Desktop\all-seeing-Telegram-bot-main"

# Проверяем Git
Write-Host "Проверяем Git..." -ForegroundColor Yellow
git --version
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Git не установлен!" -ForegroundColor Red
    Write-Host "Перезагрузитесь после установки Git" -ForegroundColor Red
    Exit 1
}

Write-Host ""
Write-Host "Инициализируем репозиторий..." -ForegroundColor Yellow
git init

Write-Host ""
Write-Host "Конфигурируем Git..." -ForegroundColor Yellow
git config user.name "akkauntboi2-ai"
git config user.email "akkauntboi2ai@example.com"

Write-Host ""
Write-Host "Добавляем все файлы..." -ForegroundColor Yellow
git add .

Write-Host ""
Write-Host "Статус:" -ForegroundColor Yellow
git status

Write-Host ""
Write-Host "Создаем коммит..." -ForegroundColor Yellow
git commit -m "Initial commit: All-Seeing Telegram Bot with Russian language support and cloud deployment"

Write-Host ""
Write-Host "Добавляем удаленный репозиторий..." -ForegroundColor Yellow
git remote add origin https://github.com/akkauntboi2-ai/botkhushet.git

Write-Host ""
Write-Host "Переименовываем ветку..." -ForegroundColor Yellow
git branch -M main

Write-Host ""
Write-Host "ВАЖНО! Когда будет запрос на пароль:" -ForegroundColor Red
Write-Host "1. Используйте Personal Access Token вместо пароля" -ForegroundColor Red
Write-Host "2. Получить токен: https://github.com/settings/tokens" -ForegroundColor Red
Write-Host "3. Выберите scopes: 'repo' и 'admin:repo_hook'" -ForegroundColor Red
Write-Host ""

Write-Host "Загружаем на GitHub..." -ForegroundColor Yellow
git push -u origin main

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "✅ Готово! Код загружен на GitHub!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Репозиторий: https://github.com/akkauntboi2-ai/botkhushet" -ForegroundColor Cyan
Write-Host ""
