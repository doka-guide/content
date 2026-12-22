---
title: "`border-image-source`"
description: "Указываем картинку, из которой браузер сделает рамку."
baseline:
  - group: border-image
    features:
      - css.properties.border-image-source
authors:
  - doka-dog
keywords:
  - картинка рамки
  - рамка из картинки
  - градиентная рамка
related:
  - css/border-image
  - css/border-style
  - css/linear-gradient
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `border-image-source` задаёт изображение для рамки элемента. Обычно его пишут в составе шортката [`border-image`](/css/border-image/).

```css
.card {
  border: 10px solid;
  border-image-source: linear-gradient(gold, tomato);
  border-image-slice: 1;
}
```

## Как пишется

- `none` — картинки нет, браузер рисует обычную рамку (значение по умолчанию);
- Изображение — ссылка на файл в [`url()`](/css/url/) или градиент, например [`linear-gradient()`](/css/linear-gradient/).
