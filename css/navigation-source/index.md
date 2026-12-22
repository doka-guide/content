---
title: "`:navigation-source`"
description: "Выбираем элемент, с которого начался переход на другую страницу."
baseline:
  - group: navigation-source
    features:
      - css.selectors.navigation-source
authors:
  - doka-dog
keywords:
  - источник навигации
  - переход между страницами
related:
  - css/view-transition
  - css/active
  - css/visited
tags:
  - doka
  - placeholder
---

## Кратко

Псевдокласс `:navigation-source` выбирает элемент, с которого начался переход на другую страницу. Например, ссылку, по которой кликнули, или отправленную форму.

```css
a:navigation-source img {
  view-transition-name: active-image;
}
```

Здесь имя для анимированного перехода получит только картинка внутри нажатой ссылки. Как настроить сам переход — в статье «[`@view-transition`](/css/view-transition/)».

## Как пишется

После селектора поставьте двоеточие и ключевое слово `navigation-source`. Псевдокласс работает со ссылками [`<a>`](/html/a/) и [`<area>`](/html/area/), формами и кнопками отправки.
