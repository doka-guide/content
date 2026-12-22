---
title: "`overflow-clip-margin`"
description: "Показываем часть содержимого за границей обрезки."
baseline:
  - group: overflow-clip-margin
    features:
      - css.properties.overflow-clip-margin
authors:
  - doka-dog
keywords:
  - обрезка содержимого
  - граница обрезки
  - overflow clip
related:
  - css/overflow
  - css/clip-path
  - css/box-model
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `overflow-clip-margin` задаёт, насколько далеко за границей элемента ещё видно содержимое. Оно работает только вместе с [`overflow: clip`](/css/overflow/). В Chrome `clip` должен быть задан по обеим осям.

```css
.card {
  overflow: clip;
  overflow-clip-margin: 20px;
}
```

## Как пишется

- Длина — расстояние от границы обрезки. По умолчанию `0`.
- `content-box`, `padding-box` или `border-box` — край [блочной модели](/css/box-model/), от которого идёт отсчёт. По умолчанию `padding-box`.

Значения можно сочетать: `overflow-clip-margin: content-box 5px`.
