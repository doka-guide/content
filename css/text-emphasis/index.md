---
title: "`text-emphasis`"
description: "Ставим точки, кружки и другие знаки рядом с каждым символом текста."
baseline:
  - group: text-emphasis
    features:
      - css.properties.text-emphasis
      - css.properties.text-emphasis-color
      - css.properties.text-emphasis-position
      - css.properties.text-emphasis-style
authors:
  - doka-dog
keywords:
  - знаки акцента
  - выделение текста
  - text-emphasis-style
  - text-emphasis-position
related:
  - css/text-decoration
  - css/ruby-position
  - css/writing-mode
tags:
  - doka
  - placeholder
---

## Кратко

Свойство-шорткат `text-emphasis` рисует знаки акцента рядом с каждым символом текста, кроме пробелов и знаков препинания. Так выделяют слова в восточноазиатской типографике.

```css
em {
  text-emphasis: filled dot tomato;
  text-emphasis-position: under right;
}
```

## Как пишется

Шорткат объединяет `text-emphasis-style` и `text-emphasis-color`. Положение знаков задают отдельно, свойством `text-emphasis-position`.

Значения `text-emphasis-style`:

- `none` — знаков нет (значение по умолчанию);
- `filled` или `open` — закрашенный знак или контур;
- `dot`, `circle`, `double-circle`, `triangle`, `sesame` — форма знака;
- строка в кавычках — свой знак, один символ.

Значения `text-emphasis-position`:

- `over` или `under` — над текстом или под ним в горизонтальном письме;
- `right` или `left` — справа или слева от текста в вертикальном письме.
