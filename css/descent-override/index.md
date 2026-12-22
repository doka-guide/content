---
title: "`descent-override`"
description: "Меняем высоту шрифта под базовой линией."
baseline:
  - group: font-metric-overrides
    features:
      - css.at-rules.font-face.descent-override
authors:
  - doka-dog
keywords:
  - метрики шрифта
  - запасной шрифт
  - сдвиг макета
related:
  - css/font-face
  - css/ascent-override
  - css/line-height
tags:
  - doka
  - placeholder
---

## Кратко

Дескриптор `descent-override` меняет метрику шрифта: сколько места он занимает под базовой линией, на которой стоят буквы. Туда попадают, например, хвостики букв «у» и «р».

```css
@font-face {
  font-family: "Fallback";
  src: local("Arial");
  descent-override: 25%;
}
```

## Как пишется

Дескриптор пишут внутри директивы [`@font-face`](/css/font-face/).

- `normal` — метрика берётся из файла шрифта (значение по умолчанию);
- проценты — новая метрика относительно размера шрифта.

Место над базовой линией меняет дескриптор [`ascent-override`](/css/ascent-override/).
