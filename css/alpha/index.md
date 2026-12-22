---
title: "`alpha()`"
description: "Меняем прозрачность цвета, не трогая сам цвет."
baseline:
  - group: alpha
    features:
      - css.types.color.alpha
authors:
  - doka-dog
keywords:
  - прозрачность
  - полупрозрачный цвет
  - альфа-канал
related:
  - css/color-mix
  - css/web-colors
  - css/opacity
tags:
  - doka
  - placeholder
---

## Кратко

Функция `alpha()` берёт цвет и возвращает его же, но с другой прозрачностью. Остальные компоненты цвета не меняются.

```css
.badge {
  background-color: alpha(from var(--brand) / 50%);
}
```

## Как пишется

- `from <цвет>` — исходный цвет в любом формате, в том числе из [кастомного свойства](/css/custom-properties/);
- Значение после слэша — новая прозрачность: число от `0` до `1`, проценты или выражение.

Внутри выражения можно использовать ключевое слово `alpha` — прозрачность исходного цвета. Например, `alpha(from var(--brand) / calc(alpha * 0.5))` сделает цвет вдвое прозрачнее.
