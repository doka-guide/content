---
title: "`column-height` и `column-wrap`"
description: "Задаём высоту колонок и переносим лишние на новый ряд."
baseline:
  - group: column-wrap
    features:
      - css.properties.column-height
      - css.properties.column-wrap
authors:
  - doka-dog
keywords:
  - высота колонок
  - перенос колонок
  - многоколоночная вёрстка
related:
  - css/columns
  - css/column-count
  - css/column-width
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `column-height` задаёт высоту колонок в [многоколоночной вёрстке](/css/columns/). Свойство `column-wrap` решает, куда денутся колонки, которые не поместились: уйдут вбок или встанут новым рядом.

```css
.article {
  column-width: 250px;
  column-height: 300px;
  column-wrap: wrap;
}
```

## Как пишется

Значения `column-height`:

- `auto` — высота зависит от контейнера и содержимого (значение по умолчанию);
- длина, например `300px` или `70vh`.

Значения `column-wrap`:

- `auto` — работает как `wrap`, если в `column-height` указана длина, иначе как `nowrap` (значение по умолчанию);
- `nowrap` — лишние колонки выходят за край контейнера вдоль строки;
- `wrap` — лишние колонки переносятся на новый ряд.
