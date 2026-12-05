---
title: "Установка сертификатов Let’s Encrypt"
description: "Настроим HTTPS для своего сайта на основе бесплатных сертификатов"
authors:
  - igsekor
contributors:
  - solarrust
editors:
  - tachisis
tags:
  - article
---

## Задача

Современный сайт должен защищать данные пользователей. Для этого нужен сертификат, который позволяет открывать сайт по защищённому протоколу HTTPS. Настроим HTTPS для веб-сервера Nginx на сертификатах [Let’s Encrypt](https://letsencrypt.org/docs/).

Подробнее о веб-сервере можно прочитать в статье «[Веб-сервер](/tools/web-server/)», подробнее о Nginx — в статье «[Веб-сервер Nginx](/tools/nginx-web-server/)». Если не совсем понятно, что такое SSL- или TLS-сертификаты, можно прочитать об этом в статье «[SSL-сертификаты](/tools/ssl-certificates/)».

## Готовое решение

Чтобы включить HTTPS для сайта, нужно получить сертификат от удостоверяющего центра. Let’s Encrypt — бесплатный удостоверяющий центр от некоммерческой группы [ISRG](https://www.abetterinternet.org/). Сертификат у него получает и продлевает программа [Certbot](https://certbot.eff.org/).

Сейчас сертификат Let’s Encrypt действует 90 дней. С 10 февраля 2027 года срок сократится до 64 дней, а с 16 февраля 2028 года — до 45 дней. Продлевать сертификат вручную не нужно: Certbot делает это сам.

Вам понадобится доступ к серверу с правами `sudo`. Домен должен указывать на IP-адрес этого сервера. Если у домена есть и IPv6-адрес (запись AAAA), он тоже должен вести на этот сервер.

### Настройте фаервол

Откройте порты для HTTP и HTTPS. HTTP нужен, чтобы Let’s Encrypt мог проверить, что домен принадлежит вам.

В Fedora, Red Hat, Oracle Linux и других дистрибутивах с RPM-пакетами обычно используют фаервол `firewalld`. Установите его:

```bash
sudo dnf -y install firewalld
```

Сервис `ssh` в `firewalld` открывает только порт 22. Если SSH работает на другом порту, откройте этот порт до запуска фаервола. Иначе новое подключение к серверу не пройдёт:

```bash
sudo firewall-offline-cmd --add-port=2222/tcp
```

Запустите фаервол:

```bash
sudo systemctl enable --now firewalld
```

Затем откройте порты командой `firewall-cmd`:

```bash
sudo firewall-cmd --permanent \
  --add-service=http --add-service=https
sudo firewall-cmd --reload
```

В Ubuntu и Debian обычно используют другой фаервол — ufw. По умолчанию он выключен.

Не включайте ufw, пока не разрешили подключение по SSH. Иначе фаервол закроет вам доступ к серверу.

```bash
sudo ufw allow OpenSSH
sudo ufw allow 'Nginx Full'
sudo ufw enable
```

Профиль `OpenSSH` открывает только порт 22. Если SSH работает на другом порту, разрешите его отдельно, например `sudo ufw allow 2222/tcp`.

Профиль `Nginx Full` открывает сразу порты 80 и 443. Он есть, только если Nginx установлен из репозитория Ubuntu или Debian. Для Nginx из другого источника откройте порты напрямую: `sudo ufw allow 80,443/tcp`.

### Установите Certbot

Авторы Certbot рекомендуют ставить его через snap. Snap — это менеджер пакетов, который ставит программу вместе со всеми зависимостями и сам её обновляет.

Если Certbot уже ставили через `apt` или `dnf`, сначала удалите его. Иначе команда `certbot` может запустить старую версию вместо snap:

```bash
# Ubuntu и Debian
sudo apt remove certbot
# Fedora, Red Hat, Oracle Linux
sudo dnf remove certbot
```

Поставьте snap:

- в Ubuntu snap уже установлен;
- в Debian и других системах — по [официальной инструкции](https://snapcraft.io/docs/installing-snapd/);
- в Fedora — командами ниже;
- в Red Hat и Oracle Linux пакет `snapd` лежит в репозитории EPEL. Сначала подключите EPEL по [инструкции Fedora](https://docs.fedoraproject.org/en-US/epel/getting-started/), потом выполните команды ниже.

Команды для Fedora, Red Hat и Oracle Linux:

```bash
sudo dnf -y install snapd
sudo systemctl enable --now snapd.socket
sudo ln -s /var/lib/snapd/snap /snap
```

Затем установите Certbot и сделайте на него символическую ссылку, чтобы команда `certbot` работала из любой папки:

```bash
sudo snap install --classic certbot
sudo ln -s /snap/bin/certbot /usr/local/bin/certbot
```

### Получите сертификат

Создайте папку для файлов сайта и папку для логов:

```bash
sudo mkdir -p /web/sites/example.com/www \
  /web/sites/example.com/logs
```

В Fedora и Red Hat работает SELinux. Он не пустит Nginx в папку вне стандартной `/usr/share/nginx/html`, пока вы не назначите ей метку SELinux, которая разрешает доступ веб-серверу:

```bash
sudo semanage fcontext -a -t httpd_sys_content_t \
  "/web/sites(/.*)?"
sudo semanage fcontext -a -t httpd_log_t \
  "/web/sites/example.com/logs(/.*)?"
sudo restorecon -Rv /web/sites
```

Базовая конфигурация Nginx для сайта:

```nginxconf
server {
    listen 80;
    listen [::]:80;
    root /web/sites/example.com/www/;
    server_name example.com www.example.com;
}
```

Сохраните её в отдельный файл. В Ubuntu и Debian положите файл в `/etc/nginx/sites-available/example.com` и включите его ссылкой из `sites-enabled`:

```bash
sudo ln -s /etc/nginx/sites-available/example.com \
  /etc/nginx/sites-enabled/
```

В Fedora и Red Hat положите файл в `/etc/nginx/conf.d/example.com.conf`. Nginx читает из этой папки все файлы с расширением `.conf`.

Проверьте конфигурацию и перезагрузите её:

```bash
sudo nginx -t
sudo systemctl reload nginx
```

Команда `reload` перечитывает конфигурацию без остановки Nginx. Если Nginx ещё не запущен, запустите его командой `sudo systemctl enable --now nginx`.

Получите сертификат. Certbot положит проверочный файл в папку из параметра `-w`, а Let’s Encrypt запросит этот файл по HTTP. Поэтому папка в `-w` должна совпадать с `root` в конфигурации.

```bash
sudo certbot certonly --webroot \
  -w /web/sites/example.com/www/ \
  --email admin@example.com \
  -d example.com -d www.example.com \
  --deploy-hook "systemctl reload nginx"
```

Параметр `--deploy-hook` после каждого продления перезагружает конфигурацию Nginx, чтобы Nginx начал использовать новый сертификат. Продление Certbot запускает сам по таймеру. Проверьте, что оно сработает:

```bash
sudo certbot renew --dry-run --run-deploy-hooks
```

Без `--run-deploy-hooks` пробный запуск пропускает `--deploy-hook` и не проверит перезагрузку Nginx.

Настраивать cron не нужно. С версии 4.0 Certbot продлевает сертификат, когда до конца срока остаётся треть. С версии 4.1 он ещё и спрашивает у Let’s Encrypt, когда пора продлевать (технология ARI). Поэтому Certbot сам подстроится под новые сроки.

### Настройте HTTPS

Замените базовую конфигурацию сайта на такую. Это пример для статического сайта:

```nginxconf
server {
    listen 80;
    listen [::]:80;

    server_name example.com www.example.com;

    location /.well-known/acme-challenge/ {
        root /web/sites/example.com/www/;
    }

    location / {
        return 301 https://$host$request_uri;
    }
}

server {
    listen 443 ssl;
    listen [::]:443 ssl;
    http2 on;

    server_name example.com www.example.com;

    ssl_certificate
      /etc/letsencrypt/live/example.com/fullchain.pem;
    ssl_certificate_key
      /etc/letsencrypt/live/example.com/privkey.pem;
    ssl_session_cache shared:SSL:10m;
    ssl_session_timeout 1d;
    ssl_protocols TLSv1.2 TLSv1.3;

    add_header Strict-Transport-Security
      "max-age=63072000" always;

    error_log /web/sites/example.com/logs/error.log;
    access_log /web/sites/example.com/logs/access.log;

    root /web/sites/example.com/www/;
    index index.html;
    error_page 404 /404/index.html;

    location / {
        try_files $uri $uri/ =404;
    }

    location ~* \.(js|css|png|jpe?g|webp|avif|svg|ico|woff2)$ {
        expires 1y;
    }
}
```

Что важно в этой конфигурации:

- Блок `location /.well-known/acme-challenge/` отдаёт проверочный файл Certbot по HTTP, без перенаправления на HTTPS. Если блок убрать, папка из параметра `-w` должна совпадать с `root` в блоке порта 443. Иначе продление не пройдёт.
- Директива `http2 on;` включает HTTP/2 в Nginx 1.25.1 и новее, например в Ubuntu 26.04 и Debian 13. Проверьте версию командой `nginx -v`. В старых версиях, например в Ubuntu 24.04 (Nginx 1.24) и Debian 12 (Nginx 1.22), её нет. Вместо неё допишите `http2` в обе директивы `listen`: `listen 443 ssl http2;`.
- Оставлены только протоколы TLS 1.2 и 1.3. TLS 1.0 и 1.1 небезопасны, браузеры отключили их в 2020 году.
- В конфигурации нет проверки отзыва сертификата через OCSP (`ssl_stapling`). Let’s Encrypt отключил OCSP в 2025 году, поэтому для его сертификатов эта настройка бесполезна.
- Заголовок `Strict-Transport-Security` велит браузеру открывать сайт только по HTTPS. `max-age=63072000` — это два года. Пока проверяете HTTPS, поставьте `max-age=300`, то есть 5 минут. Два года ставьте, когда всё работает.
- Добавляйте в `Strict-Transport-Security` значения `includeSubDomains` и `preload`, только если все поддомены сайта тоже работают по HTTPS. Отменить это будет трудно.
- `expires 1y` разрешает браузеру кэшировать статические файлы на год. Так стоит делать, только если при изменении файла меняется и его имя, например в него добавляется хеш.

Если внутри `location` написать свою директиву `add_header`, Nginx перестанет отправлять для этого `location` заголовки уровнем выше, в том числе `Strict-Transport-Security`. Чтобы этого избежать, повторите заголовок внутри `location`. В Nginx 1.29.3, 1.30 и новее можно вместо этого добавить туда `add_header_inherit merge;`.

Подобрать набор шифров и других настроек под свою версию Nginx и OpenSSL поможет [генератор конфигураций Mozilla](https://ssl-config.mozilla.org/).

Проверьте конфигурацию, перезагрузите Nginx и проверьте его состояние:

```bash
sudo nginx -t
sudo systemctl reload nginx
sudo systemctl status nginx
```
