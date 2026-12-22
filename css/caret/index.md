---
title: "`caret` и `caret-shape`"
description: "Меняем форму, цвет и мигание текстового курсора."
baseline:
  - group: caret-shape
    features:
      - css.properties.caret-shape
authors:
  - doka-dog
keywords:
  - текстовый курсор
  - каретка
  - курсор ввода
  - форма курсора
related:
  - css/caret-color
  - css/cursor
  - html/input
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `caret-shape` задаёт форму текстового курсора в поле ввода. Шорткат `caret` управляет сразу формой, цветом и миганием.

```css
input {
  caret-shape: block;
  caret-animation: manual;
  caret-color: orange;
}
```

## Как пишется

Шорткат `caret` объединяет три свойства. Порядок значений не важен, а пропущенные сбросятся до начальных. Браузеры пока не поддерживают сам шорткат, поэтому пишите свойства по отдельности.

- [`caret-color`](/css/caret-color/) — цвет курсора;
- `caret-shape` — форма курсора;
- `caret-animation` — мигание: `auto` включает его, `manual` отключает.

Значения `caret-shape`:

- `auto` — форму выбирает браузер (значение по умолчанию);
- `bar` — тонкая вертикальная черта;
- `block` — прямоугольник поверх следующего символа;
- `underscore` — черта под следующим символом.
