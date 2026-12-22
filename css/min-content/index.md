---
title: "`min-content`"
description: "Сжимаем элемент до минимальной ширины, при которой содержимое не вылезает."
baseline:
  - group: min-max-content
    features:
      - css.properties.width.min-content
authors:
  - doka-dog
keywords:
  - размер по содержимому
  - внутренние размеры
  - минимальная ширина
related:
  - css/max-content
  - css/fit-content
  - css/width
tags:
  - doka
  - placeholder
---

## Кратко

Ключевое слово `min-content` задаёт минимальный размер, при котором содержимое не выходит за край элемента. Для текста это обычно ширина самого длинного слова.

```css
figure {
  width: min-content;
}
```

Подпись под картинкой не растянет блок: текст перенесётся по ширине картинки.

## Как пишется

Ключевое слово ставят вместо длины в [`width`](/css/width/), [`height`](/css/height/) и других свойствах размера. Ещё его можно использовать в размерах колонок и рядов [грида](/css/grid-guide/).
