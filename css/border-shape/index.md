---
title: "`border-shape`"
description: "Задаём рамке произвольную форму."
baseline:
  - group: border-shape
    features:
      - css.properties.border-shape
authors:
  - doka-dog
keywords:
  - рамка произвольной формы
  - фигурная рамка
  - скошенные углы
related:
  - css/border-radius
  - css/clip-path
  - css/shape-function
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `border-shape` задаёт форму рамки. Фон и содержимое обрезаются по этой форме, а рамка и тень повторяют её контур. А вот [`clip-path`](/css/clip-path/) срезал бы и рамку, и тень.

```css
.badge {
  width: fit-content;
  aspect-ratio: 1;
  border: 4px solid currentColor;
  border-shape: circle(50%);
}
```

## Как пишется

- `none` — форма не задана (значение по умолчанию);
- Одна фигура — рамка рисуется вдоль её контура;
- Две фигуры через пробел — рамка заполняет место между внешней и внутренней.

Фигуру описывают функциями `circle()`, `ellipse()`, `inset()`, `rect()`, `polygon()`, `path()` и [`shape()`](/css/shape-function/).
