---
title: "`font-variant-emoji`"
description: "Выбираем, как показывать эмодзи: цветной картинкой или обычным символом."
baseline:
  - group: font-variant-emoji
    features:
      - css.properties.font-variant-emoji
authors:
  - doka-dog
keywords:
  - эмодзи
  - смайлики
  - цветные эмодзи
related:
  - css/font-variant
  - css/font-family
  - css/font-synthesis
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `font-variant-emoji` управляет видом эмодзи. Один и тот же символ браузер может показать цветной картинкой или одноцветным знаком, как обычный текст. Свойство действует только на символы, у которых в Юникоде есть оба варианта, например ☎.

```css
.icon {
  font-variant-emoji: text;
}
```

## Как пишется

- `normal` — вид выбирает браузер (значение по умолчанию);
- `text` — эмодзи выглядит как текст;
- `emoji` — эмодзи выглядит как цветная картинка;
- `unicode` — вид зависит от свойств символа в Юникоде.
