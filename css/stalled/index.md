---
title: "`:stalled`"
description: "Выбираем аудио и видео, загрузка которых застряла."
baseline:
  - group: media-pseudos
    features:
      - css.selectors.stalled
authors:
  - doka-dog
keywords:
  - загрузка застряла
  - загрузка видео
  - состояние плеера
  - видеоплеер
related:
  - css/buffering
  - css/playing
  - html/video
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:stalled` выбирает [`<audio>`](/html/audio/) и [`<video>`](/html/video/), которые не могут продолжить воспроизведение: браузер пытается загрузить данные, но они не приходят.

```css
.player:has(video:stalled) .network-error {
  display: block;
}
```

## Как пишется

После селектора поставьте двоеточие и ключевое слово `stalled`.

Этим состояние отличается от [`:buffering`](/css/buffering/), при котором медиа просто ждёт данных.
