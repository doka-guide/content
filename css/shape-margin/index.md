---
title: "`shape-margin` и `shape-image-threshold`"
description: "Настраиваем обтекание фигуры текстом."
baseline:
  - group: shape-outside
    features:
      - css.properties.shape-margin
      - css.properties.shape-image-threshold
authors:
  - doka-dog
keywords:
  - обтекание фигуры
  - отступ от фигуры
  - shape-outside
related:
  - css/float
  - css/shape-function
  - css/clip-path
tags:
  - doka
  - placeholder
---

## Кратко

Оба свойства работают в паре с `shape-outside`, которое задаёт форму обтекания для элемента с [`float`](/css/float/). Свойство `shape-margin` добавляет отступ между фигурой и текстом. Свойство `shape-image-threshold` помогает получить фигуру из картинки с прозрачностью.

```css
.image {
  float: left;
  margin-right: 20px;
  shape-outside: url("star.png");
  shape-image-threshold: 0.5;
  shape-margin: 20px;
}
```

Фигура вместе с отступом не выходит за внешние отступы элемента, поэтому задайте и `margin`. Картинку с другого домена браузер учтёт, только если её сервер разрешает CORS.

## Как пишется

- `shape-margin` — длина или проценты от ширины родительского блока. По умолчанию `0`.
- `shape-image-threshold` — число от `0` до `1`. В фигуру войдут пиксели, непрозрачность которых выше этого числа. По умолчанию `0`.
