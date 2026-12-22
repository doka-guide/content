---
title: "`:seeking`"
description: "Выбираем аудио и видео во время перемотки."
baseline:
  - group: media-pseudos
    features:
      - css.selectors.seeking
authors:
  - doka-dog
keywords:
  - перемотка
  - состояние плеера
  - видеоплеер
  - аудиоплеер
related:
  - css/playing
  - css/buffering
  - html/video
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:seeking` выбирает [`<audio>`](/html/audio/) и [`<video>`](/html/video/), пока браузер перематывает их к другому моменту.

```css
video:seeking {
  opacity: 0.5;
}
```

## Как пишется

После селектора поставьте двоеточие и ключевое слово `seeking`. Когда перемотка закончится, стили перестанут применяться.
