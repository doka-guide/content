---
title: "`:open`"
description: "Выбираем открытые `<details>`, `<dialog>` и списки."
baseline:
  - group: open-pseudo
    features:
      - css.selectors.open
authors:
  - doka-dog
keywords:
  - открытое состояние
  - раскрытый список
  - открытый диалог
related:
  - html/details
  - html/dialog
  - html/select
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:open` выбирает элементы, которые сейчас открыты.

```css
details:open summary {
  font-weight: bold;
}
```

## Как пишется

Псевдокласс работает с такими элементами:

- [`<details>`](/html/details/) и [`<dialog>`](/html/dialog/) с атрибутом `open`;
- [`<select>`](/html/select/) с раскрытым списком;
- [`<input>`](/html/input/) с открытой панелью выбора, например палитрой у `type="color"`.

У `<select>` и `<input>` атрибута `open` нет, поэтому селектором `[open]` их не выбрать.
