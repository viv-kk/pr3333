#!/bin/bash

# Ждем немного, чтобы сервер запустился
sleep 2

# Отправляем команды в клиент
echo "INSERT security_events {\"test\": \"initial\"}" > /tmp/client_input
echo "INSERT security_events {\"test\": \"initial1\"}" >> /tmp/client_input
echo "FIND security_events {}" >> /tmp/client_input
echo "EXIT" >> /tmp/client_input

# Запускаем клиент и передаем команды
cd /workspace/build
cat /tmp/client_input | ./db_client --host 127.0.0.1 --port 8081 --database security_db