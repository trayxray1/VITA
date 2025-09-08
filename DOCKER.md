# Docker compose окружение

## Подготовка
1. Скопируйте `env.sample` в `.env` и при необходимости измените значения:
```bash
cp env.sample .env
```

## Запуск
```bash
docker compose up -d
# или с логами
docker compose up
```
Сеть `vita` создаётся по имени в compose. Контейнеры `nginx`, `php`, `postgres` видят друг друга по сервисным именам (`php:9000`, `postgres:5432`).

- Корень сайта: `./var/local/sandboxes/dev/www` (монтируется в оба контейнера).
- Конфиг Nginx: `./nginx/default.conf`.
- База данных: `postgres:15`, данные сохраняются в volume `pgdata` (не потеряются при пересоздании).
- Порт БД на хосте управляется переменной `POSTGRES_PORT` в `.env` (по умолчанию 5432).

## Проверка работы Nginx + PHP
1. В каталоге есть пример `var/local/sandboxes/dev/www/index.php`.
2. Откройте в браузере `http://localhost:1243/` — должен отобразиться JSON с версией PHP и текущим временем. Это означает, что `nginx` проксирует запросы в `php-fpm` корректно.

## Вопросы
- Изменится ли контейнер при изменении `default.conf` в системе?
  - Это bind-монтаж. Файл меняется «на лету», применяем `reload`: `docker exec nginx nginx -s reload` (или `docker compose restart nginx`).

- Нужен ли рестарт при изменении `docker-compose.yml`?
  - `docker compose up -d` применит изменения, при необходимости пересоберёт/пересоздаст сервисы. Для полного пересоздания: `--force-recreate`.

- Почему volume для БД?
  - Чтобы данные были постоянными между рестартами контейнеров.

- Compose vs Swarm?
  - Для локалки/простых стендов — compose. Для продакшена чаще Kubernetes; Swarm прост, но малоподдерживаем. 