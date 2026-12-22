---
title: "`field-sizing`"
description: "Подгоняем размер полей формы под их содержимое."
baseline:
  - group: field-sizing
    features:
      - css.properties.field-sizing
authors:
  - doka-dog
keywords:
  - автовысота textarea
  - размер поля ввода
  - растягивающееся поле
related:
  - html/textarea
  - html/input
  - css/resize
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `field-sizing` решает, будет ли поле формы менять размер вместе с содержимым. С ним [`<textarea>`](/html/textarea/) растёт по мере ввода без JavaScript.

```css
textarea {
  field-sizing: content;
  min-width: 200px;
  max-width: 100%;
}
```

## Как пишется

- `fixed` — у поля фиксированный размер (значение по умолчанию);
- `content` — размер поля зависит от содержимого.

С `content` перестают работать атрибуты `rows` и `cols` у `<textarea>` и `size` у текстовых полей. Пустое поле может сжаться до ширины курсора, поэтому задавайте минимальную ширину.
