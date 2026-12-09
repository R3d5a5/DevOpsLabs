# DevOpsLabs

Лабораторные работы по дисциплине «Инструменты DevOps», НИТУ МИСИС.

- студент: Кущ Михаил, группа БИСТ-23-ПО3;
- вариант: 01;
- префикс ресурсов: `kushch-01`;
- слово-маркер: `sitelab`.

## Состав

| Папка | Работа | Что внутри |
|---|---|---|
| `lab1/` | Docker container как изолированный процесс | отчёт, стенд `stend/` |
| `lab2/` | Docker image и writable layer | отчёт, проект `project/` |
| `lab3/` | Сети Docker и Docker Compose | отчёт, проект `project/` |
| `lab4/` | Docker Swarm и Docker registry | отчёт, проект `project/` |

## lab1

Запуск и разбор контейнеров, публикация портов, `docker logs`, `docker inspect`, разбор двух поломок стенда.

- отчёт: [`lab1/Отчёт_ЛР1_Кущ.docx`](lab1/Отчёт_ЛР1_Кущ.docx), [`lab1/Отчёт_ЛР1_Кущ.pdf`](lab1/Отчёт_ЛР1_Кущ.pdf)
- стенд: [`lab1/stend/`](lab1/stend/)

## lab2

Сборка образа `probe`, сборочный кеш, `.dockerignore`, слой записи, тома, `ARG`/`ENV`, третий эндпоинт `/uptime`, привязка каталога.

- отчёт: [`lab2/Отчёт_ЛР2_Кущ.docx`](lab2/Отчёт_ЛР2_Кущ.docx), [`lab2/Отчёт_ЛР2_Кущ.pdf`](lab2/Отчёт_ЛР2_Кущ.pdf)
- проект: [`lab2/project/`](lab2/project/)

## lab3

Своя bridge-сеть, встроенный DNS, публикация только приложения, `compose.yaml`, том, healthcheck и разделение на две сети.

- отчёт: [`lab3/Отчёт_ЛР3_Кущ.docx`](lab3/Отчёт_ЛР3_Кущ.docx), [`lab3/Отчёт_ЛР3_Кущ.pdf`](lab3/Отчёт_ЛР3_Кущ.pdf)
- проект: [`lab3/project/`](lab3/project/)

## lab4

Docker Swarm: реплики, балансировка, самовосстановление, свой registry, rolling update и автоматический откат.

- отчёт: [`lab4/Отчёт_ЛР4_Кущ.docx`](lab4/Отчёт_ЛР4_Кущ.docx), [`lab4/Отчёт_ЛР4_Кущ.pdf`](lab4/Отчёт_ЛР4_Кущ.pdf)
- проект: [`lab4/project/`](lab4/project/)
