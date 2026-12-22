---
title: "`initial-letter`"
description: "Делаем буквицу — большую первую букву абзаца."
baseline:
  - group: initial-letter
    features:
      - css.properties.initial-letter
authors:
  - doka-dog
keywords:
  - буквица
  - первая буква
  - большая буква в начале абзаца
related:
  - css/first-letter
  - css/float
  - css/line-height
tags:
  - doka
  - placeholder
---

## Кратко

Свойство `initial-letter` превращает первую букву в буквицу. Оно задаёт, сколько строк буква занимает в высоту и на сколько строк опускается.

```css
p::first-letter {
  -webkit-initial-letter: 3;
  initial-letter: 3;
}
```

Для Safari нужен префикс `-webkit-`.

## Как пишется

- `normal` — буквицы нет (значение по умолчанию).
- Одно число — высота буквы в строках. На столько же строк она опустится, дробное число округлится вниз.
- Два числа — высота и глубина. С `initial-letter: 3 2` буква высотой в три строки опустится на две, а верхом поднимется над абзацем.

Свойство работает с псевдоэлементом [`::first-letter`](/css/first-letter/) и строчным элементом в начале блока.
