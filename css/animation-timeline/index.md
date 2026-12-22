---
title: "`animation-timeline`"
description: "Привязываем анимацию к прокрутке, а не ко времени."
baseline:
  - group: scroll-driven-animations
    features:
      - css.properties.animation-timeline
authors:
  - doka-dog
keywords:
  - анимация по скроллу
  - анимация при прокрутке
  - шкала анимации
related:
  - css/scroll-timeline
  - css/view-timeline
  - css/animation
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `animation-timeline` задаёт шкалу, по которой идёт анимация. По умолчанию это время, но можно выбрать прокрутку страницы или движение элемента через видимую часть контейнера.

```css
.progress {
  animation: grow 1ms linear;
  animation-timeline: scroll();
}
```

Длительность `1ms` нужна Firefox: без неё он не применит анимацию.

## Как пишется

- `auto` — анимация идёт по времени (значение по умолчанию);
- `none` — у анимации нет шкалы, и она не проигрывается;
- `scroll()` — анимация зависит от прокрутки контейнера;
- `view()` — анимация зависит от положения элемента в видимой части контейнера;
- Имя с двумя дефисами в начале — шкала, которую создали свойством [`scroll-timeline`](/css/scroll-timeline/) или [`view-timeline`](/css/view-timeline/).

Пишите `animation-timeline` после шортката [`animation`](/css/animation/), иначе шорткат сбросит значение к `auto`.
