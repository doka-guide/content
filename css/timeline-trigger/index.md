---
title: "`timeline-trigger`"
description: "Создаём триггер, который срабатывает в нужной точке прокрутки."
baseline:
  - group: scroll-triggered-animations
    features:
      - css.properties.timeline-trigger
authors:
  - doka-dog
keywords:
  - анимация при прокрутке
  - анимация по триггеру
  - появление при скролле
related:
  - css/animation-trigger
  - css/animation-timeline
  - css/animation
tags:
  - doka
  - placeholder
---

## Кратко

Свойство-шорткат `timeline-trigger` создаёт триггер. Он срабатывает, когда элемент попадает в заданный диапазон прокрутки, и может запустить анимацию.

```css
.card {
  timeline-trigger: --card view();
  animation: appear 0.5s both;
  animation-trigger: --card play-forwards play-backwards;
}
```

## Как пишется

- `none` — триггера нет (значение по умолчанию).
- Имя с двумя дефисами в начале. По нему триггер находит свойство [`animation-trigger`](/css/animation-trigger/).
- [Шкала анимации](/css/animation-timeline/) после имени, например `view()`.
- Диапазон после шкалы, например `contain`. Когда элемент входит в него, триггер срабатывает.
- Второй диапазон через слэш. Пока элемент внутри него, триггер остаётся активным. Если не указать, совпадает с первым.
