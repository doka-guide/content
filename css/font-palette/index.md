---
title: "`font-palette`"
description: "Выбираем палитру для цветного шрифта."
baseline:
  - group: font-palette
    features:
      - css.properties.font-palette
authors:
  - doka-dog
keywords:
  - цветной шрифт
  - палитра шрифта
  - font-palette-values
related:
  - css/font-face
  - css/font-family
  - css/font-variation-settings
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `font-palette` выбирает палитру цветного шрифта. В таком шрифте цвета символов заложены в самом файле, и вариантов может быть несколько.

```css
@font-palette-values --blue {
  font-family: "Nabla";
  base-palette: 2;
}

h1 {
  font-family: "Nabla";
  font-palette: --blue;
}
```

## Как пишется

- `normal` — основная палитра шрифта (значение по умолчанию);
- `light` — первая палитра, которую автор шрифта отметил как подходящую для светлого фона;
- `dark` — то же для тёмного фона;
- Имя с двумя дефисами в начале — палитра, описанная в директиве `@font-palette-values`;
- `palette-mix()` — смесь двух палитр.
