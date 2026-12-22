---
title: "`shape-image-threshold`"
description: "Выбираем, какие пиксели картинки войдут в фигуру обтекания."
baseline:
  - group: shape-outside
    features:
      - css.properties.shape-image-threshold
authors:
  - doka-dog
keywords:
  - обтекание картинки
  - прозрачность картинки
  - shape-outside
related:
  - css/shape-margin
  - css/float
  - css/shape-function
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `shape-image-threshold` помогает получить фигуру обтекания из картинки с прозрачностью. Саму картинку указывают в свойстве `shape-outside` у элемента с [`float`](/css/float/).

```css
.image {
  float: left;
  shape-outside: url("star.png");
  shape-image-threshold: 0.5;
}
```

Текст будет обтекать только те части картинки, непрозрачность которых выше 50 %.

## Как пишется

Укажите число от `0` до `1`. В фигуру войдут пиксели, непрозрачность которых выше этого числа. По умолчанию `0`.

Картинку с другого домена браузер учтёт, только если её сервер разрешает CORS.
