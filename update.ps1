# Остановка и удаление старого контейнера
docker stop test-container-v2
docker rm test-container-v2

# Удаление старого образа (опционально, если хотите сэкономить место)
# docker rmi test:v2

# Сборка нового образа
docker build --tag test:v2 .

# Запуск нового контейнера
docker run -d -p 3000:1234 -e PORT=1234 --name test-container-v2 test:v2

Write-Host "Контейнер успешно обновлен!"