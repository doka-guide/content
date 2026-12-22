---
title: "`contrast-color()`"
description: "Подбираем чёрный или белый цвет, контрастный к заданному."
baseline:
  - group: contrast-color
    features:
      - css.types.color.contrast-color
authors:
  - doka-dog
keywords:
  - контрастный цвет
  - цвет текста на фоне
  - контрастность
related:
  - css/web-colors
  - css/color-mix
  - css/light-dark
tags:
  - doka
  - placeholder
---

## Кратко

Функция `contrast-color()` принимает цвет и возвращает белый или чёрный — тот, который контрастнее. Если контраст одинаковый, вернётся белый.

```css
.button {
  background-color: var(--brand);
  color: contrast-color(var(--brand));
}
```

## Как пишется

В скобках указывают один цвет в любом формате.

Функция не заменяет проверку доступности. На фоне средней яркости мелкий текст может плохо читаться и с белым, и с чёрным цветом.
