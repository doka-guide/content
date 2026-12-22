---
title: "`hyphenate-character`"
description: "Выбираем знак, который браузер ставит при переносе слова."
baseline:
  - group: hyphenate-character
    features:
      - css.properties.hyphenate-character
authors:
  - doka-dog
keywords:
  - знак переноса
  - перенос слов
  - дефис при переносе
related:
  - css/hyphens
  - css/hyphenate-limit-chars
  - css/overflow-wrap
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `hyphenate-character` задаёт знак, который стоит в конце строки при переносе слова. Сами переносы включает свойство [`hyphens`](/css/hyphens/).

```css
p {
  hyphens: auto;
  hyphenate-character: "~";
}
```

## Как пишется

- `auto` — знак выбирает браузер по языку текста (значение по умолчанию);
- строка в кавычках — свой знак переноса.
