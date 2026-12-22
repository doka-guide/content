---
title: "`row-rule`"
description: "Рисуем линии в промежутках между рядами."
baseline:
  - group: gap-decorations
    features:
      - css.properties.row-rule
      - css.properties.row-rule-color
      - css.properties.row-rule-style
      - css.properties.row-rule-width
authors:
  - doka-dog
keywords:
  - линии между рядами
  - разделители в гриде
  - оформление промежутков
  - gap decorations
related:
  - css/rule
  - css/column-rule
  - css/gap
tags:
  - doka
  - placeholder
---

## Кратко

Свойство-шорткат `row-rule` рисует линии между рядами в гридах, флексах и многоколоночной вёрстке. Для линий между колонками есть [`column-rule`](/css/column-rule/).

```css
.grid {
  display: grid;
  gap: 20px;
  row-rule: 1px solid currentColor;
}
```

## Как пишется

Шорткат объединяет три свойства:

- `row-rule-width` — толщина линии;
- `row-rule-style` — стиль линии;
- `row-rule-color` — цвет линии.

Значения такие же, как у [`border`](/css/border/). Через запятую можно перечислить разные линии для разных промежутков.
