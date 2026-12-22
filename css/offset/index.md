---
title: "`offset`"
description: "Двигаем элемент по заданной траектории."
baseline:
  - group: motion-path
    features:
      - css.properties.offset
      - css.properties.offset-path
      - css.properties.offset-position
      - css.properties.offset-distance
      - css.properties.offset-rotate
      - css.properties.offset-anchor
authors:
  - doka-dog
keywords:
  - движение по траектории
  - движение по кривой
  - motion path
  - offset-path
  - offset-distance
related:
  - css/animation
  - css/transform
  - css/shape-function
tags:
  - doka
  - placeholder
---

## Кратко

Свойство-шорткат `offset` размещает элемент на заданной траектории. Если анимировать положение на ней, элемент поедет по кривой.

```css
.plane {
  offset-path: path("M 0 100 Q 150 0 300 100");
  offset-rotate: auto;
  animation: fly 3s linear infinite;
}

@keyframes fly {
  from {
    offset-distance: 0%;
  }

  to {
    offset-distance: 100%;
  }
}
```

## Как пишется

Шорткат объединяет пять свойств:

- `offset-path` — траектория: `path()`, `ray()`, [`url()`](/css/url/) или другая фигура.
- `offset-position` — начальная точка траектории, если её не задаёт сама фигура.
- `offset-distance` — положение на траектории: длина или проценты.
- `offset-rotate` — поворот элемента. С `auto` он поворачивается вдоль траектории, с `reverse` — смотрит в обратную сторону, а с углом не меняет наклон.
- `offset-anchor` — точка элемента, которая движется по траектории. По умолчанию совпадает с [`transform-origin`](/css/transform-origin/).
