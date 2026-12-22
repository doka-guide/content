---
title: "`max-content`"
description: "Растягиваем элемент по содержимому без переносов."
baseline:
  - group: min-max-content
    features:
      - css.properties.width.max-content
authors:
  - doka-dog
keywords:
  - размер по содержимому
  - внутренние размеры
  - ширина без переносов
related:
  - css/min-content
  - css/fit-content
  - css/width
tags:
  - doka
  - placeholder
---

## Кратко

Ключевое слово `max-content` задаёт размер, при котором всё содержимое помещается без переносов.

```css
.tooltip {
  width: max-content;
}
```

Размер контейнера при этом не учитывается, поэтому длинный текст может выйти за его край.

## Как пишется

Ключевое слово ставят вместо длины в [`width`](/css/width/), [`height`](/css/height/) и других свойствах размера. Ещё его можно использовать в размерах колонок и рядов [грида](/css/grid-guide/).
