# effective-mobile-kt2
# Тестовое задание Effective Mobile (DevOps Junior)
Ссылка на задание: https://github.com/9868-08/Effective-Mobile

**Что сделано:**
- Написан bash-скрипт `monitoring.sh` для проверки статуса процесса `test.sh` и отправки HTTP-запроса на API.
- Настроено логирование результатов в `/var/log/monitoring.log`.
- Созданы unit-файлы `systemd` (service и timer) для ежеминутного запуска скрипта.
- Выполнена базовая обработка таймаутов curl (исправление потенциального зависания).

**Что не сделано:**
Я не стал поднимать реальный тестовый API-сервер или настраивать балансировщик. Для основного сценария работы скрипта это не нужно.

**Инструкция:**
1. Положите скрипты `test.sh` (заглушка) и `monitoring.sh` в папку `/tmp/`.
2. Выдайте им права на выполнение: 
   `chmod +x /tmp/test.sh /tmp/monitoring.sh`
3. Запустите заглушку в фоне, чтобы было что мониторить: 
   `nohup /tmp/test.sh &`
4. Скопируйте файлы `monitoring.service` и `monitoring.timer` в системную папку: 
   `sudo cp monitoring.* /etc/systemd/system/`
5. Включите таймер командами:
   `sudo systemctl daemon-reload`
   `sudo systemctl start monitoring.timer`
   `sudo systemctl enable monitoring.timer`
6. Чтобы проверить, что всё работает, посмотрите лог: 
   `cat /var/log/monitoring.log`
