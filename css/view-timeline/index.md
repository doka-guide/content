---
title: "`view-timeline`"
description: "Создаём шкалу анимации, которая зависит от видимости элемента."
baseline:
  - group: scroll-driven-animations
    features:
      - css.properties.view-timeline
      - css.properties.view-timeline-name
      - css.properties.view-timeline-axis
      - css.properties.view-timeline-inset
authors:
  - doka-dog
keywords:
  - анимация по скроллу
  - анимация при появлении
  - шкала анимации
related:
  - css/scroll-timeline
  - css/animation-timeline
  - css/animation
tags:
  - doka
  - placeholder
---

## Кратко

Свойство-шорткат `view-timeline` создаёт именованную шкалу анимации. Она отслеживает, как элемент проходит через видимую часть прокручиваемого контейнера.

```css
.card {
  view-timeline: --card block;
  animation: appear 1ms linear both;
  animation-timeline: --card;
}
```

Шкала стоит на 0 %, когда элемент только появляется у края контейнера, и доходит до 100 %, когда он скрывается за противоположным краем.

## Как пишется

Шорткат объединяет три свойства:

- `view-timeline-name` — имя шкалы с двумя дефисами в начале или `none`;
- `view-timeline-axis` — ось прокрутки: `block` (по умолчанию), `inline`, `x` или `y`;
- `view-timeline-inset` — отступы, которые сужают или расширяют область отслеживания.

Имя шкалы указывают в свойстве [`animation-timeline`](/css/animation-timeline/).
