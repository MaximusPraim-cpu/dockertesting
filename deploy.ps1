# deploy.ps1 - Скрипт автоматического развертывания через Git

Write-Host "=== Начало развертывания ===" -ForegroundColor Cyan

# 1. Получение актуальной версии кода из репозитория
Write-Host "[1/3] Получение обновлений из GitHub..." -ForegroundColor Yellow
try {
    git pull origin main
    Write-Host "Код успешно обновлен." -ForegroundColor Green
} catch {
    Write-Host "Ошибка при получении кода: $_" -ForegroundColor Red
    exit 1
}

# 2. Остановка и удаление текущих контейнеров
Write-Host "[2/3] Остановка старых контейнеров..." -ForegroundColor Yellow
docker-compose down

# 3. Сборка и запуск новой версии
Write-Host "[3/3] Сборка и запуск новой версии приложения..." -ForegroundColor Yellow
docker-compose up -d --build

Write-Host "=== Развертывание завершено успешно! ===" -ForegroundColor Green
Write-Host "Приложение доступно по адресу: http://localhost:3000" -ForegroundColor Cyan