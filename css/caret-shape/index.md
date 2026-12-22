---
title: "`caret-shape`"
description: "Меняем форму текстового курсора в поле ввода."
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
  - css/caret
  - css/cursor
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `caret-shape` задаёт форму текстового курсора в поле ввода.

```css
input {
  caret-shape: block;
}
```

## Как пишется

- `auto` — форму выбирает браузер (значение по умолчанию);
- `bar` — тонкая вертикальная черта;
- `block` — прямоугольник поверх следующего символа;
- `underscore` — черта под следующим символом.

Цвет курсора меняет свойство [`caret-color`](/css/caret-color/).
