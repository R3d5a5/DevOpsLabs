#!/usr/bin/env bash
# Разворачивает стенд из двух сломанных контейнеров.
# Первым аргументом передайте свой префикс: ./start.sh zherdev-07
set -e

PREFIX="${1:?укажите свой префикс, например: ./start.sh zherdev-07}"
DIR="$(cd "$(dirname "$0")" && pwd)"

for n in 1 2; do
  # stderr гасим: без плагина buildx docker печатает предупреждение о legacy
  # builder, а к работе оно отношения не имеет. Ошибку сборки ловим по коду.
  if ! docker build -q -t "$PREFIX/slomano-$n:1.0" "$DIR/slomano-$n"        > /dev/null 2>&1; then
    echo "не собрался образ slomano-$n, повторите сборку без -q:" >&2
    echo "  docker build -t $PREFIX/slomano-$n:1.0 $DIR/slomano-$n" >&2
    exit 1
  fi
  docker rm -f "$PREFIX-slomano-$n" > /dev/null 2>&1 || true
done

# порты берутся с запасом от вашего порта публикации, чтобы не мешать
# основным контейнерам работы
docker run -d --name "$PREFIX-slomano-1" -p 8801:80 "$PREFIX/slomano-1:1.0" > /dev/null || true
docker run -d --name "$PREFIX-slomano-2" -p 8802:80 "$PREFIX/slomano-2:1.0" > /dev/null || true

sleep 2
echo "Стенд развёрнут. Что получилось:"
echo
docker ps -a --filter "name=$PREFIX-slomano" \
  --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo
echo "Контейнер 1 должен отвечать на http://localhost:8801"
echo "Контейнер 2 должен отвечать на http://localhost:8802"
echo "Ни один из них не отвечает. Разберитесь, почему — причины разные."
