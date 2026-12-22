---
title: "`sibling-index()` и `sibling-count()`"
description: "Узнаём номер элемента среди соседей и считаем их количество."
baseline:
  - group: sibling-count
    features:
      - css.types.sibling-index
      - css.types.sibling-count
authors:
  - doka-dog
keywords:
  - номер элемента
  - количество соседей
  - каскадная задержка
related:
  - css/nth-of-type
  - css/calc
  - css/css-counters
tags:
  - doka
  - placeholder
---

## Кратко

Функция `sibling-index()` возвращает порядковый номер элемента среди соседей. Функция `sibling-count()` возвращает общее количество соседей вместе с самим элементом.

```css
li {
  animation: appear 0.3s both;
  animation-delay: calc(sibling-index() * 100ms);
}
```

Каждый следующий пункт списка появится на 100 миллисекунд позже предыдущего.

## Как пишется

Обе функции пишутся без параметров и возвращают целое число. Его можно использовать в вычислениях, например внутри [`calc()`](/css/calc/). Нумерация начинается с единицы.
