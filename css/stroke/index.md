---
title: "`stroke`"
description: "Управляем цветом и толщиной обводки у SVG."
authors:
  - realetive
keywords:
  - svg-обводка
related:
  - html/svg
  - css/fill
  - css/hover
tags:
  - doka
---

## Кратко

Как и одноимённый SVG-атрибут, задаёт цвет обводки SVG-элемента. Толщину обводки задаёт свойство или атрибут `stroke-width`: по умолчанию она равна `1px`, а при `0` обводки не видно.

## Пример

```css
.circle {
  stroke: #123456;
}
```

## Как пишется

Свойство соответствует SVG-атрибуту `stroke` и содержит обозначение цвета.

Помимо стандартных форматов: именованного цвета (`orange`, `rebeccapurple` и др.), RGB(A), HEX и HSL(A), `stroke` поддерживает формат ссылки на SVG-элемент, который будет как паттерн заполнять площадь обводки:

```css
.circle {
  stroke: url(#pattern);
}
```

<iframe title="Заливка паттерном" src="demos/pattern/" height="166"></iframe>

## Подсказки

💡 Через CSS-свойство можно управлять цветом обводки SVG-элементов с помощью других возможностей CSS, например, при наведении курсора:

```css
.circle {
  stroke: url(#pattern);
}

.circle:hover {
  stroke: blue;
}
```
