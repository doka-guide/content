---
title: "`frame-sizing`"
description: "Подгоняем размер `<iframe>` под его содержимое."
baseline:
  - group: frame-sizing
    features:
      - css.properties.frame-sizing
authors:
  - doka-dog
keywords:
  - высота iframe
  - адаптивный iframe
  - размер фрейма
related:
  - html/iframe
  - css/height
  - css/width
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `frame-sizing` подгоняет ширину или высоту [`<iframe>`](/html/iframe/) под размер встроенной страницы.

```css
iframe {
  frame-sizing: content-height;
}
```

Встроенная страница должна разрешить это тегом [`<meta>`](/html/meta/):

```html
<meta name="responsive-embedded-sizing">
```

## Как пишется

- `auto` — размер содержимого не влияет на размер фрейма (значение по умолчанию);
- `content-width` — ширина фрейма равна ширине содержимого;
- `content-height` — высота фрейма равна высоте содержимого;
- `content-inline-size` — подгоняет размер вдоль строки;
- `content-block-size` — подгоняет размер поперёк строки.

Если содержимое изменилось, встроенная страница может сообщить новый размер методом `window.requestResize()`.
