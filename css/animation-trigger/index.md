---
title: "`animation-trigger`"
description: "Запускаем анимацию по триггеру, например при прокрутке до элемента."
baseline:
  - group: scroll-triggered-animations
    features:
      - css.properties.animation-trigger
authors:
  - doka-dog
keywords:
  - анимация при прокрутке
  - анимация по триггеру
  - появление при скролле
related:
  - css/timeline-trigger
  - css/animation
  - css/keyframes
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `animation-trigger` связывает анимацию с триггером. Анимация начнётся, когда триггер сработает, и дальше пойдёт по времени, а не вслед за прокруткой.

```css
.card {
  timeline-trigger: --card view();
  animation: appear 0.5s both;
  animation-trigger: --card play-forwards play-backwards;
}
```

## Как пишется

Сначала указывают имя триггера, который создали свойством [`timeline-trigger`](/css/timeline-trigger/). После имени идут одно или два действия: первое — когда триггер срабатывает, второе — когда перестаёт быть активным.

- `none` — ничего не делать;
- `play` — запустить анимацию;
- `play-forwards` — проиграть анимацию вперёд;
- `play-backwards` — проиграть анимацию назад;
- `play-once` — проиграть анимацию и больше не запускать её при следующих срабатываниях;
- `pause` — поставить анимацию на паузу;
- `replay` — проиграть анимацию с начала;
- `reset` — вернуть анимацию в начальное состояние.

Если вместо имени и действий написать `none`, анимация не будет зависеть от триггера. Это значение по умолчанию.
