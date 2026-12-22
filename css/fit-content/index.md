---
title: "`fit-content`"
description: "Задаём ширину по содержимому, но не больше доступного места."
baseline:
  - group: fit-content
    features:
      - css.properties.width.fit-content
authors:
  - doka-dog
keywords:
  - размер по содержимому
  - внутренние размеры
  - ширина по контенту
related:
  - css/min-content
  - css/max-content
  - css/width
tags:
  - doka
  - placeholder
---

## Кратко

Ключевое слово `fit-content` подгоняет размер под содержимое, но не даёт элементу занять больше доступного места.

```css
.button {
  display: block;
  width: fit-content;
}
```

## Как пишется

Ключевое слово ставят вместо длины в [`width`](/css/width/), [`height`](/css/height/) и других свойствах размера.

Меньше [`min-content`](/css/min-content/) элемент не станет, поэтому длинное слово может вывести его за край контейнера.
