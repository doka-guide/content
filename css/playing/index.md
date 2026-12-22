---
title: "`:playing`"
description: "Выбираем аудио и видео, которые сейчас воспроизводятся."
baseline:
  - group: media-pseudos
    features:
      - css.selectors.playing
authors:
  - doka-dog
keywords:
  - состояние плеера
  - видеоплеер
  - аудиоплеер
  - воспроизведение
related:
  - css/paused
  - html/video
  - html/audio
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:playing` выбирает [`<audio>`](/html/audio/) и [`<video>`](/html/video/), которые сейчас воспроизводятся. С ним не нужно переключать классы вроде `.is-playing` из JavaScript.

```css
video:playing {
  outline: 4px solid tomato;
}
```

## Как пишется

После селектора поставьте двоеточие и ключевое слово `playing`.

Псевдокласс работает и тогда, когда воспроизведение прервалось само, например из-за медленной сети. Пользователь не ставил медиа на паузу, поэтому браузер считает, что оно воспроизводится.
