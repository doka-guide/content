---
title: "`calc-size()`"
description: "Вычисляем размеры на основе `auto`, `min-content` и других ключевых слов."
baseline:
  - group: calc-size
    features:
      - css.types.calc-size
authors:
  - doka-dog
keywords:
  - анимация высоты
  - height auto
  - вычисления с auto
related:
  - css/calc
  - css/height
  - css/transition
tags:
  - doka
  - placeholder
---

## Кратко

Функция `calc-size()` выполняет вычисления с размерами, которые зависят от содержимого: `auto`, [`min-content`](/css/min-content/), [`max-content`](/css/max-content/), [`fit-content`](/css/fit-content/). Обычная [`calc()`](/css/calc/) с ними не работает. Ещё такие размеры можно плавно анимировать.

```css
.panel {
  height: 0;
  overflow: hidden;
  transition: height 0.3s;
}

.panel.open {
  height: calc-size(auto, size);
}
```

## Как пишется

- Первый параметр — размер, от которого считаем, например `auto`.
- Второй параметр — выражение. Ключевое слово `size` в нём означает размер из первого параметра: `calc-size(fit-content, size + 20px)`.

Если вычисления не нужны, а нужна только анимация, используйте свойство `interpolate-size: allow-keywords`. Оно наследуется, поэтому его можно задать один раз для всей страницы.
