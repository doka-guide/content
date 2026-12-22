---
title: "`:muted`"
description: "Выбираем аудио и видео с выключенным звуком."
baseline:
  - group: media-pseudos
    features:
      - css.selectors.muted
authors:
  - doka-dog
keywords:
  - без звука
  - выключенный звук
  - состояние плеера
  - видеоплеер
related:
  - css/volume-locked
  - css/playing
  - html/video
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:muted` выбирает [`<audio>`](/html/audio/) и [`<video>`](/html/video/), у которых выключен звук.

```css
.player:has(video:muted) .sound-off-icon {
  display: block;
}
```

## Как пишется

После селектора поставьте двоеточие и ключевое слово `muted`.

Псевдокласс следит за текущим состоянием звука. Селектор `[muted]` проверяет только атрибут в разметке, а он не меняется, когда пользователь включает или выключает звук.
