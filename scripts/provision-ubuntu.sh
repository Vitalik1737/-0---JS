#!/usr/bin/env bash
set -euo pipefail

if [[ "$EUID" -ne 0 ]]; then
  echo "Запустите скрипт через sudo: sudo $0"
  exit 1
fi

echo "[1/5] Обновление пакетов"
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get full-upgrade -y

echo "[2/5] Установка базовых утилит"
DEBIAN_FRONTEND=noninteractive apt-get install -y \
  htop curl wget vim ufw openssh-server ca-certificates

echo "[3/5] Создание пользователя student (если отсутствует)"
if ! id student >/dev/null 2>&1; then
  adduser --disabled-password --gecos "" student
fi
usermod -aG sudo student

echo "[4/5] Установка Node Exporter из пакета Ubuntu"
DEBIAN_FRONTEND=noninteractive apt-get install -y prometheus-node-exporter
systemctl enable --now prometheus-node-exporter

echo "[5/5] Настройка базового firewall"
ufw allow OpenSSH
# Не открываем 9100 наружу по умолчанию. При необходимости разрешите
# его только с конкретного IP машины мониторинга.
ufw --force enable

echo
echo "Готово. Проверьте:"
echo "  id student"
echo "  sudo ufw status verbose"
echo "  systemctl status prometheus-node-exporter --no-pager"
echo "  curl -I http://127.0.0.1:9100/metrics"
echo
echo "SSH hardening применяйте отдельно после настройки ключей!"
