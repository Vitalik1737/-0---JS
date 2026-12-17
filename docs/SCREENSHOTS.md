# Скриншоты для сдачи

В эту папку нужно добавить **свои реальные скриншоты** после выполнения работы. Не используйте изображения-макеты вместо подтверждения работающей системы.

Сделайте снимки экрана (PNG) и сохраните их в `screenshots/` с указанными именами:

1. `01-virtualbox-vms.png` — VirtualBox Manager, видны три ВМ DEV, STAGE, PROD.
2. `02-ubuntu-login.png` — консоль Ubuntu после установки, видны hostname и версия ОС (`hostnamectl`).
3. `03-update-and-user.png` — успешное обновление и пользователь с sudo (`id student`).
4. `04-network-dev.png` — настройки сети DEV в VirtualBox (Internal Network) и вывод `ip route`, подтверждающий отсутствие default route в интернет.
5. `05-ssh-hardening.png` — вывод `sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication'`.
6. `06-monitoring.png` — htop и/или работающий Node Exporter (`systemctl status prometheus-node-exporter`).
7. `07-port-forwarding.png` — правило NAT Port Forwarding в VirtualBox и успешное SSH-подключение.
8. `08-three-environments.png` — три ВМ и их различающиеся сетевые настройки.

## Как сделать скриншот на macOS
- Весь экран: `Shift + Command + 3`.
- Выделенная область: `Shift + Command + 4`.
- Окно: `Shift + Command + 4`, затем пробел и щелчок по окну.

Скриншоты должны показывать фактический результат на вашем компьютере. После создания положите PNG-файлы в эту папку и отправьте их в GitHub.
