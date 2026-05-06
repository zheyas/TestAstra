#!/bin/bash
# Скрипт создания cron-задания test_cron

CRON_FILE="/etc/cron.d/test_cron"
CRON_CONTENT="*/5 * * * * root /bin/date >> /tmp/runtime.txt 2>&1"

# Создаём файл с заданием
cat > "${CRON_FILE}" << EOF
# Cron job: запись времени выполнения каждые 5 минут
# Создано автоматически: $(date)
${CRON_CONTENT}
EOF

# Устанавливаем корректные права (требуется для cron.d)
chmod 644 "${CRON_FILE}"
chown root:root "${CRON_FILE}"

# Проверяем, что файл заканчивается новой строкой (требование cron)
# Если последняя строка не пустая — добавляем перевод строки
if [ -n "$(tail -c1 "${CRON_FILE}")" ]; then
    echo "" >> "${CRON_FILE}"
fi

echo " Cron-задание создано: ${CRON_FILE}"


