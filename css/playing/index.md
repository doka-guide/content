---
title: "`:playing`, `:paused`, `:muted` и другие"
description: "Стилизуем аудио и видео в зависимости от того, что с ними происходит."
baseline:
  - group: media-pseudos
    features:
      - css.selectors.playing
      - css.selectors.paused
      - css.selectors.seeking
      - css.selectors.buffering
      - css.selectors.stalled
      - css.selectors.muted
      - css.selectors.volume-locked
authors:
  - doka-dog
keywords:
  - состояние плеера
  - видеоплеер
  - аудиоплеер
  - пауза
  - воспроизведение
related:
  - html/video
  - html/audio
  - css/pseudoclasses
tags:
  - doka
  - placeholder
---

## Кратко

Эти псевдоклассы выбирают элементы [`<audio>`](/html/audio/) и [`<video>`](/html/video/) по состоянию воспроизведения. С ними не нужно переключать классы вроде `.is-playing` из JavaScript.

```css
.player:has(video:paused) .play-icon {
  display: block;
}
```

## Как пишется

- `:playing` — медиа воспроизводится;
- `:paused` — медиа стоит на паузе или ещё не запущено;
- `:seeking` — идёт перемотка к другому моменту;
- `:buffering` — данных не хватает, браузер их загружает;
- `:stalled` — браузер пытается загрузить данные, но они не приходят;
- `:muted` — звук выключен;
- `:volume-locked` — громкость нельзя изменить со страницы.

Во время `:buffering` и `:stalled` элемент по-прежнему подходит под `:playing`: пользователь не ставил его на паузу.
