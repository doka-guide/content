---
title: "Web Application Firewall"
description: "Как защитить сайт от вредных HTTP-запросов с ModSecurity и OWASP CRS"
authors:
  - disinterpreter
keywords:
  - веб-сервер
  - waf
  - настройка
related:
  - tools/web-server
  - tools/tcp-udp-protocols
  - tools/nginx-web-server
tags:
  - article
---

## Кратко

_Web Application Firewall_ (_WAF_), или межсетевой экран для веб-приложений, — программа, которая проверяет HTTP-запросы к сайту по набору правил и блокирует подозрительные.
WAF бывает модулем [веб-сервера](/tools/web-server/), отдельным сервером перед ним или сервисом облачного провайдера, например Cloudflare.

Разберём, как настроить базовый WAF на своём веб-сервере.

## Как понять

Firewall, или межсетевой экран, — программа, которая защищает сеть и разграничивает доступ.
Web Application Firewall защищает сайт: отбивает подозрительные или потенциально опасные [HTTP](/tools/http-protocol/)-запросы.
Уязвимостей много, поэтому WAF стоит поставить на любой сайт, особенно если у него есть бэкенд.

Но WAF — дополнительный слой защиты. Уязвимости в коде он не исправляет, а атакующий может подобрать запрос, который WAF пропустит.

WAF проверяет каждый пришедший HTTP-запрос по набору правил — _сигнатур_. Самый известный открытый набор — [OWASP Core Rule Set](https://coreruleset.org/) (_CRS_). Его выпускает OWASP — открытое сообщество специалистов по безопасности веб-приложений. CRS защищает от распространённых атак: SQL-инъекций, XSS, обхода путей и других.

CRS не блокирует запрос по первому совпадению. Каждое сработавшее правило добавляет запросу баллы аномалии. Если сумма достигает порога, по умолчанию 5, WAF блокирует запрос. Часть правил проверяет и ответы сервера.

У OWASP есть и [Top Ten](https://owasp.org/Top10/2025/#top-102025-list) — рейтинг десяти главных категорий рисков веб-приложений. Это не набор правил, а список того, о чём стоит помнить. CRS закрывает многие риски из него, но не все: например, ошибки в архитектуре приложения WAF не увидит.

## Установка и настройка

Используем веб-сервер [Angie](https://angie.software/). Это открытый форк [nginx](/tools/nginx-web-server/) под лицензией BSD-2-Clause от бывших разработчиков nginx. Angie совместим с nginx по конфигурации и выпускает готовые пакеты для популярных дистрибутивов Linux, в том числе с динамическими модулями вроде ModSecurity. Есть и коммерческая версия — Angie PRO.

Установку расписывать не будем: [инструкция на сайте Angie](https://angie.software/angie/docs/installation/oss_packages/) охватывает все современные операционные системы. В примерах используем Debian.

### Пример конфигурации по умолчанию

Упрощённая конфигурация сайта на сервере Angie. Директива `listen [::]:80 ipv6only=off` открывает один сокет сразу для IPv6 и IPv4:

```nginx
server {
    listen       [::]:80 ipv6only=off;
    server_name  webserver.internal;
    location / {
        root   /usr/share/angie/html;
        index  index.html index.htm;
    }
    error_page   500 502 503 504  /50x.html;
    location = /50x.html {
        root   /usr/share/angie/html;
    }
}
```

### Установка модуля

Сначала установим модуль ModSecurity. Он добавляет WAF в Angie:

```bash
sudo apt install angie-module-modsecurity
```

После установки появится такое сообщение:

```text
----------------------------------------------------------------------

The ModSecurity dynamic module for Angie has been installed.
To enable this module, add the following to /etc/angie/angie.conf
and reload angie:

    load_module modules/ngx_http_modsecurity_module.so;

Please refer to the module documentation for further details:
https://github.com/owasp-modsecurity/ModSecurity-nginx

----------------------------------------------------------------------
```

Добавим эту строку в файл `/etc/angie/angie.conf`, как просит сообщение. Строка должна стоять в начале файла, до блоков `events` и `http`:

```nginx
load_module modules/ngx_http_modsecurity_module.so;

events {
    worker_connections  65536;
}
```

### Установка сигнатур

Для работы WAF нужны сигнатуры, возьмём [CRS](https://github.com/coreruleset/coreruleset/).
В примере ставим версию 4.22.0: на ней сняты логи ниже. Актуальный номер смотрите на [странице релизов CRS](https://github.com/coreruleset/coreruleset/releases). Для рабочего сайта подойдёт ветка с долгой поддержкой, она отмечена в списке как LTS.

Скачаем набор нужной версии по [git](/tools/git-cli/)-тегу. На минимальном Debian git может не оказаться, тогда сначала установите его командой `sudo apt install git`.

```bash
cd /var/lib/angie/modsecurity/
sudo git clone -b v4.22.0 \
  https://github.com/coreruleset/coreruleset
```

Не выходя из директории `/var/lib/angie/modsecurity/`, создадим рабочие файлы настроек из примеров. Для этого скопируем их без расширения `.example`:

```bash
cd coreruleset
sudo cp crs-setup.conf.example crs-setup.conf
cd rules
sudo cp REQUEST-900-EXCLUSION-RULES-BEFORE-CRS.conf.example \
  REQUEST-900-EXCLUSION-RULES-BEFORE-CRS.conf
sudo cp RESPONSE-999-EXCLUSION-RULES-AFTER-CRS.conf.example \
  RESPONSE-999-EXCLUSION-RULES-AFTER-CRS.conf
```

Файлы `REQUEST-900-…` и `RESPONSE-999-…` нужны для исключений. В них потом добавляют правила для обычных запросов, которые WAF ошибочно счёл опасными.

Подключим сигнатуры к ModSecurity. Для этого в файле `/etc/angie/modsecurity/rules.conf` уберите `#` перед этими строками:

```text
Include /var/lib/angie/modsecurity/coreruleset/crs-setup.conf
Include /var/lib/angie/modsecurity/coreruleset/rules/*.conf
```

### Подключение ModSecurity к сайту

Осталось подключить ModSecurity к нужному сайту. Добавьте две строки в блок `server` сайта, например после директивы `server_name`. Итоговая конфигурация:

```nginx
server {
    listen       [::]:80 ipv6only=off;
    server_name  webserver.internal;
    modsecurity on;
    modsecurity_rules_file /etc/angie/modsecurity/rules.conf;
    location / {
        root   /usr/share/angie/html;
        index  index.html index.htm;
    }
    error_page   500 502 503 504  /50x.html;
    location = /50x.html {
        root   /usr/share/angie/html;
    }
}
```

Проверим конфигурацию командой `sudo angie -t`. Должно получиться так:

```text
angie: the configuration file /etc/angie/angie.conf syntax is ok
angie: configuration file /etc/angie/angie.conf test is successful
```

Перезапустим веб-сервер командой `sudo systemctl restart angie` или `sudo service angie restart`.

## Проверка

Кажется, всё включено, но это надо проверить. Отправим утилитой curl запрос, похожий на [SQL-инъекцию](/tools/web-security/):

```bash
curl http://webserver.internal/?id=1%27%20OR%201=1--
```

Сейчас ModSecurity работает в режиме обнаружения: записывает подозрительные запросы в лог, но пропускает их.

Откроем лог `/var/log/angie/modsecurity/audit.log`. Путь к нему задаёт директива `SecAuditLog` в настройках ModSecurity. Запись разбита на секции с буквами от A до Z. В секции B — запрос, в E и F — тело и заголовки ответа, в H — сработавшие правила:

```text
---YfbqJyDU---A--
[10/Jan/2026:12:04:30 +0300] 176803587034.394162 ::ffff:192.168.1.10 30579 ::ffff:192.168.1.123 80
---YfbqJyDU---B--
GET /?id=1%27%20OR%201=1-- HTTP/1.1
Host: webserver.internal
User-Agent: curl/8.0.1
Accept: */*

---YfbqJyDU---D--

---YfbqJyDU---E--
<!DOCTYPE html>\x0a<html>\x0a<head>\x0a<title>Welcome to Angie!</title>\x0a<style>\x0ahtml { color-scheme: light dark; }\x0abody { width: 35em; margin: 0 auto;\x0afont-family: Tahoma, Verdana, Arial, sans-serif; }\x0a</style>\x0a</head>\x0a<body>\x0a<h1>Welcome to Angie!</h1>\x0a<p>If you see this page, the Angie web server is successfully installed and\x0aworking. Further configuration is required.</p>\x0a\x0a<p>For online documentation and support please refer to\x0a<a href="https://en.angie.software/">angie.software</a>.</p>\x0a\x0a<p><em>Thank you for using Angie.</em></p>\x0a</body>\x0a</html>\x0a

---YfbqJyDU---F--
HTTP/1.1 200
Server: nginx/1.29.3
Date: Sat, 10 Jan 2026 09:04:30 GMT
Content-Length: 546
Content-Type: text/html
Last-Modified: Mon, 29 Dec 2025 19:50:50 GMT
Connection: keep-alive
ETag: "6952db9a-222"

---YfbqJyDU---H--
ModSecurity: Warning. detected SQLi using libinjection. [file "/var/lib/angie/modsecurity/coreruleset/rules/REQUEST-942-APPLICATION-ATTACK-SQLI.conf"] [line "46"] [id "942100"] [rev ""] [msg "SQL Injection Attack Detected via libinjection"] [data "Matched Data: s&1c found within ARGS:id: 1' OR 1=1--"] [severity "2"] [ver "OWASP_CRS/4.22.0"] [maturity "0"] [accuracy "0"] [tag "application-multi"] [tag "language-multi"] [tag "platform-multi"] [tag "attack-sqli"] [tag "paranoia-level/1"] [tag "OWASP_CRS"] [tag "OWASP_CRS/ATTACK-SQLI"] [tag "capec/1000/152/248/66"] [hostname "webserver.internal"] [uri "/"] [unique_id "176803587034.394162"] [ref "v9,11"]
ModSecurity: Warning. Matched "Operator `Ge' with parameter `5' against variable `TX:BLOCKING_INBOUND_ANOMALY_SCORE' (Value: `5' ) [file "/var/lib/angie/modsecurity/coreruleset/rules/REQUEST-949-BLOCKING-EVALUATION.conf"] [line "222"] [id "949110"] [rev ""] [msg "Inbound Anomaly Score Exceeded (Total Score: 5)"] [data ""] [severity "0"] [ver "OWASP_CRS/4.22.0"] [maturity "0"] [accuracy "0"] [tag "anomaly-evaluation"] [tag "OWASP_CRS"] [hostname "webserver.internal"] [uri "/"] [unique_id "176803587034.394162"] [ref ""]

---YfbqJyDU---I--

---YfbqJyDU---J--

---YfbqJyDU---Z--
```

Запрос прошёл: в секции F код 200, а в секции H — предупреждения о сработавших правилах.

Перед включением блокировки посмотрите в логе, какие обычные запросы WAF счёл опасными. Это ложные срабатывания. Для них добавьте исключения. Исключения с действием `ctl:` пишите в `REQUEST-900-EXCLUSION-RULES-BEFORE-CRS.conf`, а директивы вроде `SecRuleRemoveById` — в `RESPONSE-999-EXCLUSION-RULES-AFTER-CRS.conf`. Подробнее — в [документации CRS о ложных срабатываниях](https://coreruleset.org/docs/2-how-crs-works/2-3-false-positives-and-tuning/).

## Включение блокировки

Переведём WAF в режим блокировки. В файле `/etc/angie/modsecurity/modsecurity.conf` замените значение директивы `SecRuleEngine` с `DetectionOnly` на `On`:

```text
SecRuleEngine On
```

Не забудьте проверить конфигурацию и перезапустить веб-сервер.

## Проверка блокировки

Повторим curl-запрос и посмотрим лог. Ниже только секции F и H, длинные строки сокращены:

```text
---AUbE1s6z---F--
HTTP/1.1 403
Server: nginx/1.29.3
Date: Sat, 10 Jan 2026 09:10:28 GMT
Content-Length: 153
Content-Type: text/html
Connection: keep-alive

---AUbE1s6z---H--
ModSecurity: Warning. detected SQLi using libinjection.
  … [id "942100"]
  [msg "SQL Injection Attack Detected via libinjection"] …
ModSecurity: Access denied with code 403 (phase 2).
  … [id "949110"]
  [msg "Inbound Anomaly Score Exceeded (Total Score: 5)"] …
```

Теперь в секции F код 403, а не 200, а в секции H — «Access denied». Всё работает: WAF блокирует подозрительный запрос.

## Другие веб-серверы

Те же шаги можно повторить на nginx и Apache HTTP Server: модуль ModSecurity есть и для них. Но установка и настройка там зависят от операционной системы и её пакетов.

Ещё Angie с WAF можно поставить перед вашим веб-сервером: он пропустит к нему только запросы, которые прошли проверку. А можно целиком [перенести сайт с nginx на Angie](https://angie.software/angie/docs/configuration/migration/).
