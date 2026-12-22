---
title: "`sibling-count()`"
description: "Считаем, сколько элементов лежит в одном родителе."
baseline:
  - group: sibling-count
    features:
      - css.types.sibling-count
authors:
  - doka-dog
keywords:
  - количество элементов
  - количество соседей
related:
  - css/sibling-index
  - css/nth-of-type
  - css/calc
tags:
  - doka
  - placeholder
---

## Кратко

Функция `sibling-count()` возвращает количество соседей элемента вместе с ним самим.

```css
ul {
  display: flex;
}

li {
  width: calc(100% / sibling-count());
}
```

Пункты списка поделят ширину поровну, сколько бы их ни было.

## Как пишется

Функция пишется без параметров и возвращает целое число. Его можно использовать в вычислениях, например внутри [`calc()`](/css/calc/).

Номер самого элемента возвращает функция [`sibling-index()`](/css/sibling-index/).
