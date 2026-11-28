#!/bin/bash
set -euo pipefail

echo "=== 1. Синхронизация репозиториев ==="
emaint sync -a

echo "=== 2. Обновление @world (-avuDU) ==="
emerge -vuDU @world

echo "=== 3. Очистка неиспользуемых пакетов (--depclean) ==="
emerge --depclean

echo "=== 4. Проверка и пересборка поломанных библиотек (revdep-rebuild) ==="
revdep-rebuild -i

echo "=== 5. Чистка (eclean-dist) ==="
eclean-dist --deep

echo "=== Готово! Обновление и очистка завершены. ==="
