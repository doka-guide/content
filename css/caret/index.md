---
title: "`caret`"
description: "Управляем цветом, формой и миганием текстового курсора одним свойством."
authors:
  - doka-dog
keywords:
  - текстовый курсор
  - каретка
  - курсор ввода
related:
  - css/caret-shape
  - css/caret-color
  - css/cursor
tags:
  - doka
  - placeholder
---

## Кратко

Свойство-шорткат `caret` управляет текстовым курсором в поле ввода: его цветом, формой и миганием.

Браузеры пока не поддерживают сам шорткат, поэтому пишите свойства по отдельности:

```css
input {
  caret-color: orange;
  caret-shape: block;
  caret-animation: manual;
}
```

## Как пишется

Шорткат объединяет три свойства:

- [`caret-color`](/css/caret-color/) — цвет курсора;
- [`caret-shape`](/css/caret-shape/) — форма курсора;
- `caret-animation` — мигание: `auto` включает его, `manual` отключает.

Порядок значений не важен: `caret: block manual orange`. Пропущенные значения сбросятся до начальных.
