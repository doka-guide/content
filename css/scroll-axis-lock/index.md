---
title: "`scroll-axis-lock`"
description: "Разрешаем прокручивать область по диагонали."
baseline:
  - group: scroll-axis-lock
    features:
      - css.properties.scroll-axis-lock
authors:
  - doka-dog
keywords:
  - прокрутка по диагонали
  - блокировка оси прокрутки
related:
  - css/overflow
  - css/touch-action
  - css/overscroll-behavior
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `scroll-axis-lock` определяет, может ли браузер удерживать прокрутку на одной оси. Без такой фиксации область можно свободно двигать по диагонали. Это удобно для карт и больших схем.

```css
.map {
  overflow: auto;
  scroll-axis-lock: none;
}
```

## Как пишется

- `auto` — браузер может удерживать прокрутку на одной оси (значение по умолчанию);
- `none` — браузер не фиксирует ось.
