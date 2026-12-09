#!/usr/bin/env bash
# Убирает стенд за собой: контейнеры и образы.
set -e

PREFIX="${1:?укажите свой префикс, например: ./stop.sh zherdev-07}"

for n in 1 2; do
  docker rm -f "$PREFIX-slomano-$n" > /dev/null 2>&1 || true
  docker rmi "$PREFIX/slomano-$n:1.0" > /dev/null 2>&1 || true
done

echo "Стенд убран."
