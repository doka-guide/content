---
title: "`row-rule` и `rule`"
description: "Рисуем линии в промежутках между рядами и колонками."
baseline:
  - group: gap-decorations
    features:
      - css.properties.row-rule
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
  - css/column-rule
  - css/gap
  - css/grid-guide
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `row-rule` рисует линии между рядами в гридах, флексах и многоколоночной вёрстке. Линии между колонками задаёт [`column-rule`](/css/column-rule/), а шорткат `rule` — и те и другие сразу.

```css
.grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
  rule: 1px solid currentColor;
}
```

## Как пишется

В `row-rule` и `rule` указывают толщину, стиль и цвет линии, как в [`border`](/css/border/). Через запятую можно перечислить разные линии для разных промежутков.

Поведение линий настраивают отдельные свойства:

- `rule-break` — прерывать ли линии там, где промежутки пересекаются;
- `rule-inset` — насколько отодвинуть концы линий;
- `rule-overlap` — какие линии рисовать сверху: между рядами или между колонками;
- `rule-visibility-items` — рисовать ли линии рядом с пустыми ячейками.
