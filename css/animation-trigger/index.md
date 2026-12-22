---
title: "`timeline-trigger` и `animation-trigger`"
description: "Запускаем анимацию, когда элемент доходит до нужной точки прокрутки."
baseline:
  - group: scroll-triggered-animations
    features:
      - css.properties.animation-trigger
      - css.properties.timeline-trigger
authors:
  - doka-dog
keywords:
  - анимация при прокрутке
  - анимация по триггеру
  - появление при скролле
related:
  - css/animation
  - css/scroll-timeline
  - css/keyframes
tags:
  - doka
  - placeholder
---

## Кратко

Свойства `timeline-trigger` и `animation-trigger` запускают анимацию, когда элемент попадает в заданный диапазон прокрутки. Дальше анимация идёт по времени, а не следует за прокруткой.

```css
.card {
  animation: appear 0.5s both;
  timeline-trigger: --card view();
  animation-trigger: --card play-forwards play-backwards;
}
```

## Как пишется

Свойство `timeline-trigger` создаёт триггер. В нём указывают имя с двумя дефисами в начале и [шкалу анимации](/css/animation-timeline/), например `view()`. После шкалы можно задать диапазон, в котором триггер срабатывает.

Свойство `animation-trigger` связывает анимацию с триггером. После имени триггера идут одно или два действия: первое — для входа в диапазон, второе — для выхода из него.

- `none` — ничего не делать;
- `play` — запустить анимацию;
- `play-forwards` — проиграть анимацию вперёд;
- `play-backwards` — проиграть анимацию назад;
- `play-once` — проиграть анимацию и больше не запускать её при следующих срабатываниях;
- `pause` — поставить анимацию на паузу;
- `replay` — проиграть анимацию с начала;
- `reset` — вернуть анимацию в начальное состояние.
