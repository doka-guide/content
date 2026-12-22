---
title: "`rule`"
description: "Рисуем линии в промежутках между рядами и колонками одним свойством."
baseline:
  - group: gap-decorations
    features:
      - css.properties.rule
      - css.properties.rule-break
      - css.properties.rule-inset
      - css.properties.rule-overlap
      - css.properties.rule-visibility-items
authors:
  - doka-dog
keywords:
  - линии между ячейками
  - разделители в гриде
  - оформление промежутков
  - gap decorations
related:
  - css/row-rule
  - css/column-rule
  - css/gap
tags:
  - doka
  - placeholder
---

## Кратко

Свойство-шорткат `rule` рисует одинаковые линии между рядами и между колонками. Оно заменяет пару [`row-rule`](/css/row-rule/) и [`column-rule`](/css/column-rule/).

```css
.grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  rule: 1px solid currentColor;
}
```

## Как пишется

Укажите толщину, стиль и цвет линии, как в [`border`](/css/border/). Через запятую можно перечислить разные линии для разных промежутков.

Поведение линий настраивают отдельные свойства:

- `rule-break` — прерывать ли линии там, где промежутки пересекаются;
- `rule-inset` — насколько отодвинуть концы линий;
- `rule-overlap` — какие линии рисовать сверху: между рядами или между колонками;
- `rule-visibility-items` — рисовать ли линии рядом с пустыми ячейками.
