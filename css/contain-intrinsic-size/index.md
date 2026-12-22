---
title: "`contain-intrinsic-size`"
description: "Подсказываем браузеру размер элемента, пока содержимое не показано на экране."
baseline:
  - group: contain-intrinsic-size
    features:
      - css.properties.contain-intrinsic-size
      - css.properties.contain-intrinsic-width
      - css.properties.contain-intrinsic-height
      - css.properties.contain-intrinsic-block-size
      - css.properties.contain-intrinsic-inline-size
authors:
  - doka-dog
keywords:
  - content-visibility
  - размер до отрисовки
  - производительность
related:
  - css/width
  - css/height
  - css/aspect-ratio
tags:
  - doka
  - placeholder
---

## Кратко

Свойство-шорткат `contain-intrinsic-size` задаёт размер, который браузер возьмёт вместо размера содержимого, когда оно не участвует в расчёте: при `contain: size` или `content-visibility`. Обычно его пишут вместе с `content-visibility: auto`: пока браузер не отрисовал содержимое, элемент не схлопывается и полоса прокрутки не скачет.

```css
.article {
  content-visibility: auto;
  contain-intrinsic-size: auto 500px;
}
```

## Как пишется

- `none` — размер не задан (значение по умолчанию);
- Длина — размер элемента, например `500px`;
- `auto` и длина — браузер запомнит настоящий размер после первой отрисовки, а до неё возьмёт длину.

Одно значение задаёт и ширину, и высоту. Два значения — сначала ширину, потом высоту.

Каждую сторону можно задать отдельно: `contain-intrinsic-width`, `contain-intrinsic-height`, `contain-intrinsic-inline-size` и `contain-intrinsic-block-size`.
