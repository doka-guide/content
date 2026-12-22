---
title: "`ascent-override`"
description: "Меняем высоту шрифта над базовой линией."
baseline:
  - group: font-metric-overrides
    features:
      - css.at-rules.font-face.ascent-override
authors:
  - doka-dog
keywords:
  - метрики шрифта
  - запасной шрифт
  - сдвиг макета
related:
  - css/font-face
  - css/descent-override
  - css/line-height
tags:
  - doka
  - placeholder
---

## Кратко

Дескриптор `ascent-override` меняет метрику шрифта: сколько места он занимает над базовой линией, на которой стоят буквы. С ним запасной шрифт можно подогнать под основной по высоте, чтобы текст меньше прыгал после загрузки.

```css
@font-face {
  font-family: "Fallback";
  src: local("Arial");
  ascent-override: 90%;
}
```

## Как пишется

Дескриптор пишут внутри директивы [`@font-face`](/css/font-face/).

- `normal` — метрика берётся из файла шрифта (значение по умолчанию);
- проценты — новая метрика относительно размера шрифта.

Место под базовой линией меняет дескриптор [`descent-override`](/css/descent-override/).
