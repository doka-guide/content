---
title: "`:buffering`"
description: "Выбираем аудио и видео, которым не хватает данных для воспроизведения."
baseline:
  - group: media-pseudos
    features:
      - css.selectors.buffering
authors:
  - doka-dog
keywords:
  - буферизация
  - загрузка видео
  - состояние плеера
  - видеоплеер
related:
  - css/stalled
  - css/playing
  - html/video
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:buffering` выбирает [`<audio>`](/html/audio/) и [`<video>`](/html/video/), которые не могут продолжить воспроизведение, потому что ждут загрузки данных.

```css
.player:has(video:buffering) .loader {
  display: block;
}
```

## Как пишется

После селектора поставьте двоеточие и ключевое слово `buffering`.

Элемент в этом состоянии по-прежнему подходит под [`:playing`](/css/playing/): пользователь не ставил его на паузу.
