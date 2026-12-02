---
title: "Как сделать превью проекта на собственном сервере"
description: "Как собирать превью пулреквестов на своём сервере с помощью GitHub Actions и Nginx"
authors:
  - igsekor
contributors:
  - solarrust
tags:
  - article
---

## Задача

В проекте часто нужно смотреть сборки из неосновной ветки репозитория. В крупных проектах этим занимаются отдельные инженеры. А что, если вы один на проекте, работаете над проектом с открытым кодом или у вас маленькая команда без нужных специалистов?

Есть готовые сервисы. Для статического сайта подойдут [GitHub Pages](https://pages.github.com), [Netlify](https://docs.netlify.com/deploy/deploy-types/deploy-previews/) или [Surge](https://surge.sh). Но если есть свой выделенный сервер, возможностей гораздо больше. Почему бы не использовать уже имеющийся ресурс?

## Готовое решение

Моё решение использует веб-сервер [Nginx](https://nginx.org), а кроме него понадобятся только стандартные утилиты: `certbot`, `rsync` и `cron`. При этом решение легко приспособить под свои нужды.

Разберём пример. У вас есть репозиторий _https://github.com/success-org/success-net_. В нём лежит статический сайт _success.net_ на движке [11ty](https://www.11ty.dev), над ним работает команда разработчиков. Сайт собирает [GitHub Actions](https://docs.github.com/en/actions), а на сервере работает Nginx.

Цель — смотреть превью сайта из каждого пулреквеста. Превью будет доступно по адресу `https://0000.dev.success.net`, где `0000` — номер пулреквеста.

Воркфлоу, то есть файл с описанием сборки для GitHub Actions, соберёт сайт и скопирует его на сервер по SSH. Nginx отдаст каждую сборку на своём поддомене.

Сайт на сервер выкладывает пользователь `deploy`. Добавьте два секрета на странице настроек репозитория, в нашем примере это _https://github.com/success-org/success-net/settings/secrets/actions_:

- `DEPLOY_KEY` — приватный ключ пользователя `deploy`.
- `KNOWN_HOSTS` — публичный ключ сервера. Получите его один раз командой `ssh-keyscan dev.success.net`. Сверьте отпечаток с ключом на самом сервере через `ssh-keygen -lf` и сохраните вывод `ssh-keyscan` в секрет.

Создайте в директории _.github/workflows_ новый воркфлоу. Назовём его _pr-preview.yml_:

```yaml
name: PR Preview

on:
  pull_request:

concurrency:
  group: pr-preview-${{ github.event.pull_request.number }}
  cancel-in-progress: true

jobs:
  pr-preview:
    if: >-
      ${{ !github.event.pull_request.head.repo.fork
      && github.actor != 'dependabot[bot]' }}
    runs-on: ubuntu-latest
    permissions:
      contents: read
      pull-requests: write
    env:
      PR: ${{ github.event.pull_request.number }}
      SHA: ${{ github.event.pull_request.head.sha }}
      SERVER: deploy@dev.success.net
      RUN_URL: >-
        ${{ format('{0}/{1}/actions/runs/{2}',
        github.server_url, github.repository, github.run_id) }}
    steps:
      - name: Загрузка проекта
        uses: actions/checkout@v7
      - name: Установка Node.js и кэширование модулей
        uses: actions/setup-node@v7
        with:
          node-version: 26
          cache: npm
      - name: Сообщение о начале публикации превью
        uses: marocchino/sticky-pull-request-comment@v3
        with:
          header: preview
          message: >-
            Идёт сборка и публикация превью…
            [Подробнее](${{ env.RUN_URL }})
      - name: Установка модулей
        run: npm ci
      - name: Установка ключа для пользователя
        env:
          DEPLOY_KEY: ${{ secrets.DEPLOY_KEY }}
          KNOWN_HOSTS: ${{ secrets.KNOWN_HOSTS }}
        run: |
          set -eu
          mkdir -p ~/.ssh
          printf '%s\n' "$DEPLOY_KEY" > ~/.ssh/success_deploy
          printf '%s\n' "$KNOWN_HOSTS" >> ~/.ssh/known_hosts
          chmod 600 ~/.ssh/success_deploy
      - name: Сборка и публикация сайта
        run: |
          cp .env.success .env
          npm run preview
          DEPLOY_PATH="/web/sites/dev.success.net/pr/$PR"
          ssh -i ~/.ssh/success_deploy "$SERVER" \
            mkdir -p "$DEPLOY_PATH"
          rsync -e "ssh -i $HOME/.ssh/success_deploy" \
            --archive --progress --compress --delete \
            dist/ "$SERVER:$DEPLOY_PATH"
          echo "Ссылка на превью — https://$PR.dev.success.net"
      - name: Сообщение о неудаче публикации превью
        uses: marocchino/sticky-pull-request-comment@v3
        if: failure()
        with:
          header: preview
          message: >-
            Превью контента из ${{ env.SHA }} не опубликовано.
            Ошибка сборки или публикации.
            [Подробнее](${{ env.RUN_URL }})
      - name: Сообщение об успехе публикации превью
        uses: marocchino/sticky-pull-request-comment@v3
        with:
          header: preview
          message: >-
            [Превью](https://${{ env.PR }}.dev.success.net)
            контента из ${{ env.SHA }} опубликовано
```

Готовый GitHub Action [`marocchino/sticky-pull-request-comment`](https://github.com/marketplace/actions/sticky-pull-request-comment) оставляет комментарий к пулреквесту и на каждом шаге правит его на месте: комментарии с одинаковым `header` считаются одним. Чтобы писать комментарии, токену `GITHUB_TOKEN` нужно право `pull-requests: write` — его выдаёт блок `permissions`.

Если один из шагов упадёт, GitHub пропустит следующие шаги без условия `if`: по умолчанию у них стоит `if: success()`. Шаги с `if: failure()` выполнятся, поэтому джоба сообщит об ошибке в комментарии.

Секреты попадают в команды через переменные окружения из блока `env:`. Их не подставляют выражением прямо в текст команды. Иначе GitHub вставит значение в скрипт до запуска, и кавычки или спецсимволы в нём сломают команду.

Условие `if` на джобе не запускает её для пулреквестов, которым GitHub не передаёт секреты:

- из форков;
- от Dependabot, бота GitHub для обновления зависимостей.

Блок `concurrency` отменяет предыдущую сборку, если в пулреквест пришёл новый коммит.

Перед тем как сохранить файл, проверьте последние версии всех готовых GitHub Actions.

<aside>

⚠️ Воркфлоу на событие `pull_request` GitHub берёт из ветки пулреквеста. Значит, любой, кто может пушить в репозиторий, может изменить воркфлоу и получить ключ `DEPLOY_KEY`. Давайте право записи в репозиторий только тем, кому доверяете доступ к серверу.

</aside>

Директории закрытых пулреквестов останутся на сервере. Удаляйте их отдельным воркфлоу, например, _pr-preview-cleanup.yml_:

```yaml
name: PR Preview Cleanup

on:
  pull_request:
    types: [closed]

concurrency:
  group: pr-preview-${{ github.event.pull_request.number }}
  cancel-in-progress: true

jobs:
  cleanup:
    if: >-
      ${{ !github.event.pull_request.head.repo.fork
      && github.actor != 'dependabot[bot]' }}
    runs-on: ubuntu-latest
    env:
      PR: ${{ github.event.pull_request.number }}
    steps:
      - name: Установка ключа для пользователя
        env:
          DEPLOY_KEY: ${{ secrets.DEPLOY_KEY }}
          KNOWN_HOSTS: ${{ secrets.KNOWN_HOSTS }}
        run: |
          set -eu
          mkdir -p ~/.ssh
          printf '%s\n' "$DEPLOY_KEY" > ~/.ssh/success_deploy
          printf '%s\n' "$KNOWN_HOSTS" >> ~/.ssh/known_hosts
          chmod 600 ~/.ssh/success_deploy
      - name: Удаление превью
        run: |
          ssh -i ~/.ssh/success_deploy deploy@dev.success.net \
            rm -rf "/web/sites/dev.success.net/pr/$PR"
```

У воркфлоу удаления та же группа `concurrency`, что и у сборки. Поэтому они не идут одновременно: если пулреквест закрыли во время сборки, GitHub её отменит.

GitHub не запускает воркфлоу на событие `pull_request`, если в пулреквесте есть конфликт. Директории таких пулреквестов удаляйте вручную.

Теперь настройте сервер. Nginx должен отдавать каждое превью на своём поддомене. Примерный файл конфигурации:

```nginxconf
server {
    listen   80;
    server_name *.dev.success.net;

    error_log /web/sites/dev.success.net/logs/error.log;
    access_log /web/sites/dev.success.net/logs/access.log;

    location / {
      return 301 https://$host$request_uri;
    }
}

server {
    listen 443 ssl;
    http2 on;
    server_name ~^(?<pr>[0-9]+)\.dev\.success\.net$;

    brotli on;

    ssl_certificate
        /etc/letsencrypt/live/dev.success.net/fullchain.pem;
    ssl_certificate_key
        /etc/letsencrypt/live/dev.success.net/privkey.pem;

    root /web/sites/dev.success.net/pr/$pr;

    error_log /web/sites/dev.success.net/logs/error.log;
    access_log /web/sites/dev.success.net/logs/access.log;

    error_page 404 /404.html;

    location / {
        try_files $uri $uri/ =404;
    }
}

```

В файле конфигурации переменная `$pr` отвечает за номер пулреквеста: Nginx берёт её из именованной группы в регулярном выражении `server_name`. Сборки сайта из пулреквестов хранятся в директориях _/web/sites/dev.success.net/pr/0000/_. Журналы ошибок и всех запросов к сайту хранятся в директории _/web/sites/dev.success.net/logs/_.

В старых версиях Nginx конфигурацию нужно поправить:

- До версии 1.25.1 вместо `http2 on` пишите `listen 443 ssl http2;`.
- До версии 1.27.3 по умолчанию включены устаревшие TLS 1.0 и TLS 1.1. Отключите их строкой `ssl_protocols TLSv1.2 TLSv1.3;` в блоке `http`. В блоке `server` Nginx может её не учесть, если это не сервер по умолчанию.

Директива `brotli` работает только с модулем `ngx_brotli`. Если модуля нет, пишите `gzip on;`.

<aside>

📚 В этой статье используем сертификаты Let’s Encrypt для нашего сайта. Если не знаете, как с ними работать, прочитайте рецепт «[Установка сертификатов Let’s Encrypt](/recipes/lets-encrypt-nginx/)». Если хотите узнать о сертификатах в общем, прочитайте статью «[SSL-сертификаты](/tools/ssl-certificates/)».

</aside>

Каждый пулреквест добавляет новый поддомен. Выпускать сертификат на каждый долго, к тому же можно упереться в лимиты Let’s Encrypt. Поэтому удобнее один wildcard-сертификат: его выпускают на имя со звёздочкой, и он подходит для всех поддоменов.

Wildcard-сертификат действует только на один уровень поддоменов. Для адресов вида `0000.dev.success.net` нужен сертификат на `*.dev.success.net`, а не на `*.success.net`. Получите его так:

1. Выполните команду `/usr/bin/certbot certonly --manual --preferred-challenges=dns --email hi@success.net --agree-tos --cert-name dev.success.net -d '*.dev.success.net'`. Команда покажет TXT-запись. Добавьте её в DNS у своего провайдера и нажмите <kbd>Enter</kbd> в терминале.
1. Утилита `certbot` сохранит файлы сертификата в директорию `/etc/letsencrypt/live/dev.success.net/`. Этот путь и указан в конфигурации Nginx. Флаг `--cert-name` задаёт последнюю часть пути. Nginx нужны два файла из неё: _fullchain.pem_ (сертификат) и _privkey.pem_ (приватный ключ).

Сертификат, полученный с флагом `--manual`, не продлевается автоматически: команду придётся повторять до окончания срока действия. Писем об окончании срока Let’s Encrypt больше не присылает, а сам срок постепенно сокращает с 90 до 45 дней. Чтобы продление работало само, используйте плагин `certbot` для вашего DNS-провайдера, например, `certbot-dns-cloudflare`.

Каждое превью — полная копия сайта, и вместе они занимают много места на диске. Большинство файлов в нём совпадают с эталонной сборкой из основной ветки, она лежит в _/web/sites/success.net/www/_. Такие файлы можно периодически заменять жёсткими ссылками на эталон. Жёсткая ссылка — это второе имя того же файла на диске.

Символическая ссылка не подходит. Она указывает на имя файла, и после обновления основной ветки превью показало бы новую версию.

Сохраните скрипт в директории _/web/sites/dev.success.net/_ под именем _hardlinks.sh_:

```bash
#!/bin/sh
set -eu

# Эталонная сборка сайта из основной ветки
REFERENCE=/web/sites/success.net/www

# Обходим поддиректории с собранными версиями сайта
for dir in /web/sites/dev.success.net/pr/*/; do
  # Если превью нет, шаблон не раскрывается — пропускаем его
  [ -d "$dir" ] || continue
  cd "$dir"
  # Ищем файлы, которые совпадают с эталонной версией сайта
  diff -rqs "$REFERENCE" . |
    grep ' are identical$' |
    sed -e 's/^Files //' -e 's/ and / /' \
        -e 's/ are identical$//' |
    while read -r source target; do
      # Уже жёсткая ссылка с прошлого запуска — пропускаем
      [ "$source" -ef "$target" ] && continue
      ln -f "$source" "$target"
    done
done
```

Скрипт работает при четырёх условиях:

- В именах файлов нет пробелов.
- _/web/sites/success.net/_ и _/web/sites/dev.success.net/_ лежат на одном диске или томе. Жёсткая ссылка не может вести в другую файловую систему.
- У пользователя, который запускает скрипт, есть право записи в директории превью.
- Пользователь может создать жёсткую ссылку на файлы эталона. В большинстве дистрибутивов Linux включена защита `fs.protected_hardlinks`: она разрешает ссылку только на свой файл или на файл, который пользователь может читать и менять.

Проще всего, когда эталоном и превью владеет один пользователь. В примере владелец всех файлов и поддиректорий в _/web/sites/_ — `deploy:deploy`.

После работы скрипта файл эталона и файл превью — один и тот же файл на диске. Если изменить его на месте, изменятся и эталон, и все превью. `rsync` по умолчанию так не делает: он записывает новую версию во временный файл и переименовывает его в старое имя, а сам старый файл не трогает. Поэтому:

- обновляйте и эталон, и превью через `rsync` без флага `--inplace`;
- не собирайте сайт прямо в _/web/sites/success.net/www/_;
- не копируйте туда файлы через `cp`.

Остаётся запускать скрипт по расписанию, например, каждое утро в 5:00. Для этого создайте файл _deploy_ в директории _/etc/cron.d/_:

```bash
0 5 * * * deploy sh /web/sites/dev.success.net/hardlinks.sh
```

Служба _cron_ пропустит файл, если:

- владелец файла не `root`;
- группа или остальные пользователи могут менять файл;
- в имени файла есть точки, это правило _cron_ в Debian и Ubuntu;
- последняя строка не заканчивается переводом строки.

Получилось несложное решение для превью. Любой из предложенных шагов можно использовать и отдельно, применяйте с умом! 🙃
