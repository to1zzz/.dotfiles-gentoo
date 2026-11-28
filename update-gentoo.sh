#!/bin/bash
set -euo pipefail

echo "=== 1. Синхронизация репозиториев ==="
emaint sync -a

echo "=== 2. Обновление @world ==="
emerge -avuDU @world

echo "=== 3. Пересборка пакетов со старыми библиотеками ==="
emerge -av @preserved-rebuild

echo "=== 4. Очистка неиспользуемых пакетов ==="
emerge --ask --depclean

echo "=== 5. Пересборка пакетов со старыми библиотеками ==="
emerge -av @preserved-rebuild

echo "=== 6. Глубокая проверка битых ссылок библиотек ==="
revdep-rebuild -i

echo "=== 7. Очистка старых дистрибутивов ==="
eclean-dist --deep

echo "=== Готово! Система полностью обновлена и очищена. ==="
