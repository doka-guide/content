---
title: "`ascent-override` и `descent-override`"
description: "Подгоняем высоту строки запасного шрифта под основной."
baseline:
  - group: font-metric-overrides
    features:
      - css.at-rules.font-face.ascent-override
      - css.at-rules.font-face.descent-override
authors:
  - doka-dog
keywords:
  - метрики шрифта
  - запасной шрифт
  - сдвиг макета
  - верхний выносной элемент
related:
  - css/font-face
  - css/font-size-adjust
  - css/line-height
tags:
  - doka
  - placeholder
---

## Кратко

Дескрипторы `ascent-override` и `descent-override` меняют метрики шрифта: сколько места он занимает над базовой линией, на которой стоят буквы, и под ней. С ними запасной шрифт можно подогнать под основной по высоте, чтобы текст меньше прыгал после загрузки. Ширину символов подгоняет дескриптор `size-adjust`.

```css
@font-face {
  font-family: "Fallback";
  src: local("Arial");
  ascent-override: 90%;
  descent-override: 25%;
}
```

## Как пишется

Дескрипторы пишут внутри директивы [`@font-face`](/css/font-face/).

- `normal` — метрика берётся из файла шрифта (значение по умолчанию);
- Проценты — новая метрика относительно размера шрифта.
