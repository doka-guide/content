---
title: "`sibling-index()`"
description: "Узнаём порядковый номер элемента среди соседей."
baseline:
  - group: sibling-count
    features:
      - css.types.sibling-index
authors:
  - doka-dog
keywords:
  - номер элемента
  - порядковый номер
  - каскадная задержка
related:
  - css/sibling-count
  - css/nth-of-type
  - css/calc
tags:
  - doka
  - placeholder
---

## Кратко

Функция `sibling-index()` возвращает порядковый номер элемента среди соседей.

```css
li {
  animation: appear 0.3s both;
  animation-delay: calc(sibling-index() * 100ms);
}
```

Каждый следующий пункт списка появится на 100 миллисекунд позже предыдущего.

## Как пишется

Функция пишется без параметров и возвращает целое число. Его можно использовать в вычислениях, например внутри [`calc()`](/css/calc/). Нумерация начинается с единицы.

Общее количество соседей возвращает функция [`sibling-count()`](/css/sibling-count/).
