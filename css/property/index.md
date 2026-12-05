---
title: "`@property`"
description: "Задаём CSS-переменной тип, начальное значение и наследование, чтобы её можно было плавно анимировать."
baseline:
  - group: registered-custom-properties
    features:
      - css.at-rules.property
authors:
  - drakesbot12
keywords:
  - типизация CSS-переменных
  - регистрация CSS-переменных
  - анимация CSS-переменных
  - пользовательские свойства
related:
  - css/transition
  - css/animation
  - css/keyframes
tags:
  - doka
---

## Кратко

`@property` — это CSS-директива, которая регистрирует CSS-переменную и задаёт ей строгий тип.

С её помощью можно задать:

- какой тип значений принимает переменная;
- начальное значение;
- будет ли она наследоваться.

Это делает CSS-переменные предсказуемыми и даёт возможность анимировать их напрямую.

## Пример

```html
<div class="conic-effect"></div>
```

```css
@property --angle {
  syntax: "<angle>";
  inherits: false;
  initial-value: 0deg;
}

.conic-effect {
  --color: #2E9AFF;
  height: 200px;
  width: 200px;
  border-radius: 50%;

  background: conic-gradient(
    var(--color) var(--angle),
    transparent 0
  );

  animation: conic-effect 2s ease-in-out infinite alternate;
}

@keyframes conic-effect {
  0% { --angle: 0deg; }
  100% { --angle: 360deg; }
}
```

<iframe title="Анимация с использованием @property" src="demos/basic/" height="340"></iframe>

## Как понять

Обычные CSS-переменные (`--var`) браузер воспринимает как строки без типа.

Без `@property`:

- браузер не знает тип переменной;
- при анимации значение переключается скачком в середине, без плавного перехода.

С `@property`:

- переменная становится типизированной;
- браузер понимает, как вычислять промежуточные значения;
- CSS-переменные можно плавно анимировать напрямую.

## Как пишется

```css
@property --name {
  syntax: "<type>";
  inherits: true | false;
  initial-value: value;
}
```

Имя переменной всегда начинается с `--`.

Дескрипторы `syntax` и `inherits` обязательны. Без любого из них браузер игнорирует правило.

То же самое можно сделать в JavaScript через `CSS.registerProperty()`:

```js
CSS.registerProperty({
  name: '--angle',
  syntax: '<angle>',
  inherits: false,
  initialValue: '0deg',
})
```

## Дескрипторы

### `syntax`

Определяет, какие значения разрешены для переменной.

Это **строка**, внутри которой описывается тип данных.

### Основные типы

#### Примитивные типы

- `<color>` — любой CSS-цвет: `red`, `#fff`, `rgb(0 0 0)`;
- `<length>` — длина: `10px`, `2em`, `1rem`, `50vh`;
- `<percentage>` — проценты: `50%`, `100%`;
- `<number>` — число без единиц измерения: `1`, `0.5`, `10`;
- `<angle>` — угол: `45deg`, `1turn`, `0.5rad`.

#### Комбинации типов

Можно задавать несколько вариантов:

```css
@property --size {
  syntax: "<length> | <percentage>";
  inherits: false;
  initial-value: 100px;
}
```

Здесь разрешены либо длины, например `5px`, либо проценты, например `5%`.

#### Списки значений

Символ `+` означает список значений через пробел:

```css
@property --colors {
  syntax: "<color>+";
  inherits: false;
  initial-value: red blue green;
}
```

Символ `#` означает список значений через запятую:

```css
@property --palette {
  syntax: "<color>#";
  inherits: false;
  initial-value: red, blue, green;
}
```

#### Любые значения

```css
@property --anything {
  syntax: "*";
  inherits: false;
  initial-value: 0;
}
```

Синтаксис `"*"` разрешает любое значение, но тогда типизация фактически отключается.

### `inherits`

Определяет, наследуется ли значение переменной:

- `true` — значение передаётся от родителя к потомку;
- `false` — у каждого элемента своё независимое значение.

#### Пример наследования

```css
@property --theme-color {
  syntax: "<color>";
  inherits: true;
  initial-value: black;
}

body {
  --theme-color: blue;
}

p {
  color: var(--theme-color); /* blue */
}
```

Если бы было `inherits: false`, `p` не получил бы значение от `body` и был бы равен значению по умолчанию (`initial-value`).

### `initial-value`

Значение по умолчанию, которое используется, если переменная не задана.

```css
@property --gap {
  syntax: "<length>";
  inherits: false;
  initial-value: 10px;
}
```

<aside>

⚠️ `initial-value` обязателен, если `syntax` не равен `"*"`. Его значение должно быть **вычислительно независимым**.

</aside>

#### Что значит «вычислительно независимое»

Значение не должно зависеть от элемента, на котором используется: например, от его размера шрифта. Допустимо:

```css
initial-value: 10px;
```

```css
initial-value: 45deg;
```

Но недопустимо:

```css
initial-value: 3em; /* зависит от размера шрифта элемента */
```

## Подсказки

💡 Если переменная должна анимироваться, почти всегда стоит использовать `@property`.

💡 Если `syntax` не равен `"*"` и `initial-value` не указан, правило недействительно, и браузер его проигнорирует.

💡 `@property` особенно полезна для анимации градиентов, прогресс-баров, темизации и других анимаций интерфейса без JavaScript.
