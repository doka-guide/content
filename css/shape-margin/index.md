---
title: "`shape-margin`"
description: "Добавляем отступ между фигурой и текстом, который её обтекает."
baseline:
  - group: shape-outside
    features:
      - css.properties.shape-margin
authors:
  - doka-dog
keywords:
  - обтекание фигуры
  - отступ от фигуры
  - shape-outside
related:
  - css/shape-image-threshold
  - css/float
  - css/shape-function
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `shape-margin` добавляет отступ между текстом и фигурой, которую он обтекает. Фигуру задаёт свойство `shape-outside` у элемента с [`float`](/css/float/).

```css
.circle {
  float: left;
  width: 200px;
  height: 200px;
  margin-right: 20px;
  shape-outside: circle(50%);
  shape-margin: 20px;
}
```

Фигура вместе с отступом не выходит за внешние отступы элемента, поэтому задайте и [`margin`](/css/margin/).

## Как пишется

Укажите длину или проценты от ширины родительского блока. По умолчанию `0`.
