---
title: "`min-content`, `max-content` и `fit-content`"
description: "Задаём размер элемента по его содержимому."
baseline:
  - group: min-max-content
    features:
      - css.properties.width.min-content
      - css.properties.width.max-content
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
  - css/width
  - css/height
  - css/box-sizing
tags:
  - doka
  - placeholder
---

## Кратко

Ключевые слова `min-content`, `max-content` и `fit-content` задают размер по содержимому элемента. Их можно использовать в [`width`](/css/width/), [`height`](/css/height/) и других свойствах размера.

```css
.button {
  width: fit-content;
}
```

## Как пишется

- `min-content` — минимальная ширина, при которой содержимое не выходит за край. Обычно это ширина самого длинного слова.
- `max-content` — ширина содержимого без переносов.
- `fit-content` — ширина по содержимому, но не больше доступного места. Меньше `min-content` элемент не станет, поэтому длинное слово может вывести его за край контейнера.
