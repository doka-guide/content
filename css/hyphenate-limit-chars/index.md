---
title: "`hyphenate-limit-chars`"
description: "Запрещаем переносить слишком короткие слова."
baseline:
  - group: hyphenate-limit-chars
    features:
      - css.properties.hyphenate-limit-chars
authors:
  - doka-dog
keywords:
  - перенос слов
  - короткие слова
  - минимальная длина слова
related:
  - css/hyphens
  - css/hyphenate-character
  - css/overflow-wrap
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `hyphenate-limit-chars` задаёт минимальную длину слова, которое можно переносить, и минимальную длину его частей. Сами переносы включает свойство [`hyphens`](/css/hyphens/).

```css
p {
  hyphens: auto;
  hyphenate-limit-chars: 8 3 3;
}
```

## Как пишется

Укажите от одного до трёх значений:

1. минимальная длина слова;
1. минимум символов до переноса;
1. минимум символов после переноса.

Вместо любого числа можно написать `auto` — тогда значение подберёт браузер. Это значение по умолчанию.
