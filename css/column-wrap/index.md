---
title: "`column-wrap`"
description: "Решаем, переносить ли лишние колонки на новый ряд."
baseline:
  - group: column-wrap
    features:
      - css.properties.column-wrap
authors:
  - doka-dog
keywords:
  - перенос колонок
  - многоколоночная вёрстка
related:
  - css/column-height
  - css/columns
  - css/column-count
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `column-wrap` решает, куда в [многоколоночной вёрстке](/css/columns/) денутся колонки, которые не поместились: уйдут вбок или встанут новым рядом.

```css
.article {
  column-width: 250px;
  column-height: 300px;
  column-wrap: wrap;
}
```

## Как пишется

- `auto` — работает как `wrap`, если в [`column-height`](/css/column-height/) указана длина, иначе как `nowrap` (значение по умолчанию);
- `nowrap` — лишние колонки выходят за край контейнера вдоль строки;
- `wrap` — лишние колонки переносятся на новый ряд.
