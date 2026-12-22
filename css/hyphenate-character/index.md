---
title: "`hyphenate-character` и `hyphenate-limit-chars`"
description: "Выбираем знак переноса и запрещаем переносить короткие слова."
baseline:
  - group: hyphenate-character
    features:
      - css.properties.hyphenate-character
  - group: hyphenate-limit-chars
    features:
      - css.properties.hyphenate-limit-chars
authors:
  - doka-dog
keywords:
  - знак переноса
  - перенос слов
  - дефис при переносе
related:
  - css/hyphens
  - css/overflow-wrap
  - css/word-break
tags:
  - doka
  - placeholder
---

## Кратко

Оба свойства настраивают переносы, которые включает [`hyphens`](/css/hyphens/). Свойство `hyphenate-character` задаёт знак в конце строки, а `hyphenate-limit-chars` — минимальную длину слова и его частей.

```css
p {
  hyphens: auto;
  hyphenate-character: "~";
  hyphenate-limit-chars: 8 3 3;
}
```

## Как пишется

Значения `hyphenate-character`:

- `auto` — знак выбирает браузер по языку текста (значение по умолчанию);
- строка в кавычках — свой знак переноса.

В `hyphenate-limit-chars` указывают от одного до трёх значений:

1. минимальная длина слова, которое можно переносить;
1. минимум символов до переноса;
1. минимум символов после переноса.

Вместо любого числа можно написать `auto` — тогда значение подберёт браузер.
