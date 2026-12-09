# probe-swarm — лабораторная работа № 4

Приложение probe под управлением Docker Swarm, образ из локального реестра.

- студент: Кущ Михаил, группа БИСТ-23-ПО3;
- вариант: 01;
- префикс: `kushch-01`;
- порт публикации: `8003`;
- порт внутри: `5001`;
- подсеть: `10.21.0.0/24`;
- база: `postgres:16-alpine`;
- реплик web: `2`;
- порт реестра: `6001`;
- слово-маркер: `sitelab`.

## Состав

- `app.py` — приложение probe с заметками в базе;
- `Dockerfile` — сборка образа, `STOPSIGNAL SIGINT`, `ARG VERSION`;
- `stack.yaml` — стек Swarm: web (2 реплики), db, том, healthcheck, rolling update
  с `failure_action: rollback`;
- `requirements.txt` — зависимости.

## Запуск

```sh
docker swarm init --advertise-addr eth0
docker build --build-arg VERSION=4.1 -t localhost:6001/kushch-01/probe:4.1 .
docker push localhost:6001/kushch-01/probe:4.1
docker stack deploy -c stack.yaml kushch-01
docker stack services kushch-01
```

Для запуска нужен локальный реестр на порту `6001` и образ базы в нём:
`localhost:6001/postgres:16-alpine`.
