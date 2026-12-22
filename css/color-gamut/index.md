---
title: "`color-gamut`"
description: "Узнаём, насколько насыщенные цвета может показать экран."
baseline:
  - group: color-gamut
    features:
      - css.at-rules.media.color-gamut
authors:
  - doka-dog
keywords:
  - цветовой охват
  - широкий охват
  - яркие цвета
  - display p3
related:
  - css/media
  - css/color-function
  - css/web-colors
tags:
  - doka
  - placeholder
---

## Кратко

Медиавыражение `color-gamut` проверяет, какой диапазон цветов, или цветовой охват, поддерживают браузер и экран. С ним можно включить более насыщенные цвета там, где их видно.

```css
.banner {
  background-color: #ff4d00;
}

@media (color-gamut: p3) {
  .banner {
    background-color: color(display-p3 1 0.35 0);
  }
}
```

## Как пишется

- `srgb` — примерно охват sRGB или шире. Подходит почти любой цветной экран.
- `p3` — примерно охват Display P3 или шире.
- `rec2020` — примерно охват Rec. 2020 или шире.

Каждый следующий охват включает предыдущий. Поэтому экран с поддержкой `p3` подойдёт и под условие `srgb`.
