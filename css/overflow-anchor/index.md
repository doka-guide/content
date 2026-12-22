---
title: "`overflow-anchor`"
description: "Решаем, удерживать ли текст на месте, когда меняется содержимое выше."
baseline:
  - group: overflow-anchor
    features:
      - css.properties.overflow-anchor
authors:
  - doka-dog
keywords:
  - привязка прокрутки
  - scroll anchoring
  - скачет страница
related:
  - css/overflow
  - css/scroll-behavior
  - css/overscroll-behavior
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `overflow-anchor` управляет привязкой прокрутки. Когда содержимое выше по странице меняет высоту, браузер сам сдвигает прокрутку, чтобы текст перед глазами не прыгал.

```css
.chat-messages {
  overflow-anchor: none;
}
```

## Как пишется

- `auto` — браузер может выбрать этот элемент для привязки прокрутки (значение по умолчанию);
- `none` — браузер не использует элемент и его содержимое для привязки.

Обычно менять значение не нужно. Отключайте привязку, если она мешает вашей логике прокрутки.
