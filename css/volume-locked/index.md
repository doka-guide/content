---
title: "`:volume-locked`"
description: "Выбираем аудио и видео, громкость которых нельзя изменить со страницы."
baseline:
  - group: media-pseudos
    features:
      - css.selectors.volume-locked
authors:
  - doka-dog
keywords:
  - громкость
  - регулятор громкости
  - состояние плеера
  - видеоплеер
related:
  - css/muted
  - html/video
  - html/audio
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:volume-locked` выбирает [`<audio>`](/html/audio/) и [`<video>`](/html/video/), если браузер или пользователь зафиксировали громкость и страница не может её менять.

```css
.player:has(video:volume-locked) .volume-slider {
  display: none;
}
```

Регулятор громкости в таком плеере бесполезен, поэтому мы его прячем.

## Как пишется

После селектора поставьте двоеточие и ключевое слово `volume-locked`.
