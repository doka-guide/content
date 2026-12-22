---
title: "`text-combine-upright`"
description: "Ставим несколько символов горизонтально внутри вертикального текста."
baseline:
  - group: text-combine-upright
    features:
      - css.properties.text-combine-upright
authors:
  - doka-dog
keywords:
  - вертикальный текст
  - татэ-тю-ёко
  - цифры в вертикальном тексте
related:
  - css/writing-mode
  - css/text-orientation
  - css/font-variant-east-asian
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `text-combine-upright` помещает несколько символов на место одного в вертикальном тексте. Так в японской и китайской вёрстке пишут числа, например даты.

```css
.date {
  writing-mode: vertical-rl;
}

.date span {
  text-combine-upright: all;
}
```

## Как пишется

- `none` — символы идут как обычно (значение по умолчанию);
- `all` — все символы внутри элемента встают горизонтально и занимают место одного.

Свойство работает только при вертикальном направлении текста, которое задаёт [`writing-mode`](/css/writing-mode/).
