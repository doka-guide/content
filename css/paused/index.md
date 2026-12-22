---
title: "`:paused`"
description: "Выбираем аудио и видео, которые стоят на паузе."
baseline:
  - group: media-pseudos
    features:
      - css.selectors.paused
authors:
  - doka-dog
keywords:
  - пауза
  - состояние плеера
  - видеоплеер
  - аудиоплеер
related:
  - css/playing
  - html/video
  - html/audio
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:paused` выбирает [`<audio>`](/html/audio/) и [`<video>`](/html/video/), которые стоят на паузе или ещё не запущены.

```css
.player:has(video:paused) .play-icon {
  display: block;
}
```

Иконка появится, только когда видео внутри плеера не воспроизводится.

## Как пишется

После селектора поставьте двоеточие и ключевое слово `paused`. Противоположное состояние выбирает псевдокласс [`:playing`](/css/playing/).
