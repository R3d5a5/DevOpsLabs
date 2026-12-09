# probe-net — лабораторная работа № 3

Учебный сервис probe с заметками в базе и стенд Docker Compose.

- студент: Кущ Михаил, группа БИСТ-23-ПО3;
- вариант: 01;
- префикс: `kushch-01`;
- порт публикации: `8003`;
- порт приложения внутри: `5001`;
- база: `postgres:16-alpine`, том `data`;
- подсеть back-сети: `10.21.0.0/24`;
- слово-маркер: `sitelab`;
- третий сервис: `redis`.

## Состав

- `app.py` — приложение probe с эндпоинтами `/`, `/me`, `/notes`;
- `Dockerfile` — сборка образа `kushch-01/probe:3.0`;
- `compose.yaml` — итоговый стенд: web, db, redis, сети front/back, том, healthcheck;
- `requirements.txt` — зависимости.

## Запуск

```sh
docker build -t kushch-01/probe:3.0 .
docker compose up -d --build
curl -s localhost:8003/me
curl -s -X POST localhost:8003/notes -d text=kushch-01-sitelab
curl -s localhost:8003/notes
docker compose down -v
```

В стенде база не публикуется наружу, доступна только web в сети `back`.
Сервис `redis` подключён только к сети `front` и базе не виден.
