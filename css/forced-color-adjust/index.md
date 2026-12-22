---
title: "`forced-color-adjust`"
description: "Решаем, может ли браузер менять цвета элемента в режиме принудительных цветов."
baseline:
  - group: forced-colors
    features:
      - css.properties.forced-color-adjust
authors:
  - doka-dog
keywords:
  - принудительные цвета
  - высокая контрастность
  - режим контрастности
related:
  - a11y/forced-colors
  - css/color-scheme
  - css/print-color-adjust
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `forced-color-adjust` управляет цветами элемента в [режиме принудительных цветов](/a11y/forced-colors/). В этом режиме браузер заменяет цвета сайта на палитру, которую выбрал пользователь.

```css
.color-sample {
  forced-color-adjust: none;
}
```

## Как пишется

- `auto` — браузер меняет цвета элемента (значение по умолчанию).
- `none` — цвета элемента остаются такими, как в стилях.
- `preserve-parent-color` — работает как `none`, но унаследованный цвет текста элемент берёт у родителя уже заменённым. Поддерживают только браузеры на Chromium.

Отключайте замену, только когда без исходного цвета теряется смысл. Например, у образцов цвета в карточке товара.
