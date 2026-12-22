---
title: "`column-height`"
description: "Задаём высоту колонок в многоколоночной вёрстке."
baseline:
  - group: column-wrap
    features:
      - css.properties.column-height
authors:
  - doka-dog
keywords:
  - высота колонок
  - многоколоночная вёрстка
related:
  - css/column-wrap
  - css/columns
  - css/column-width
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `column-height` задаёт высоту колонок в [многоколоночной вёрстке](/css/columns/).

```css
.article {
  column-width: 250px;
  column-height: 300px;
}
```

## Как пишется

- `auto` — высота зависит от контейнера и содержимого (значение по умолчанию);
- длина, например `300px` или `70vh`.

Если задать длину, лишние колонки перенесутся на новый ряд. Это поведение меняет свойство [`column-wrap`](/css/column-wrap/).
