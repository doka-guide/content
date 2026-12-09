---
title: "Плавное раскрытие выпадающего меню"
description: "Раскрываем меню на чистом CSS без расчёта высоты в JavaScript и знания количества элементов."
authors:
  - solarrust
contributors:
  - skorobaeus
related:
  - css/numeric-types
  - html/button
  - css/transition
tags:
  - article
---

## Задача

Иногда встречается задача: создать выпадающее меню, которое будет плавно раскрываться. Анимацию сделаем на чистом CSS, без расчёта высоты в JavaScript. Вся магия кроется в единице измерения [`lh`](/css/numeric-types/). Будем менять высоту строки, и меню плавно раскроется.

## Готовое решение

Разметка тут не главное, её можно адаптировать под свою задачу. Возьмём простой вариант с кнопкой и списком ссылок.

```html
<div class="container">
  <button
    class="button"
    aria-expanded="false"
    aria-controls="list"
  >
    Меню
  </button>

  <ul class="menu" id="list" inert>
    <li class="menu-item">
      <a href="#" class="menu-link">Винни-Пух</a>
    </li>
    <li class="menu-item">
      <a href="#" class="menu-link">Тигра</a>
    </li>
    <li class="menu-item">
      <a href="#" class="menu-link">Пятачок</a>
    </li>
  </ul>
</div>
```

Основная работа — в CSS. Вот готовый код, а разбор стилей ниже.

```css
.button {
  inline-size: 100%;
  padding: 0.5lh 1.5lh;
  font: inherit;
  color: currentColor;
  background-color: #f28482;
  border: none;
  cursor: pointer;
}

.button:hover,
.button:focus-visible {
  background-color: #f5cac3;
}

.menu {
  position: relative;
  display: grid;
  margin-block: 0.5lh 0;
  padding: 0;
  list-style: none;
  background-color: #f28482;

  overflow: hidden;
  line-height: 0;
  color: transparent;
  transition: line-height 0.5s, color 0.5s;
}

.menu-item {
  overflow: hidden;
}

.menu-link {
  display: block;
  padding: 0.5lh 80px;
  color: inherit;
  text-decoration: none;
}

.menu-link:hover,
.menu-link:focus-visible {
  background-color: #f5cac3;
}

.button.active ~ .menu {
  line-height: 1.2;
  color: currentColor;
}
```

По клику на кнопку JavaScript делает три вещи:

- переключает класс `.active` у кнопки;
- меняет значение атрибута [`aria-expanded`](/a11y/aria-expanded/);
- включает или выключает атрибут [`inert`](/html/inert/) у меню.

```js
const button = document.querySelector('.button')
const menu = document.querySelector('.menu')

button.addEventListener('click', () => {
  button.classList.toggle('active')
  const isOpen = button.classList.contains('active')

  button.setAttribute(
    'aria-expanded',
    isOpen ? 'true' : 'false'
  )
  menu.inert = !isOpen
})
```

<iframe title="Плавное выпадающее меню" src="demos/final/" height="450"></iframe>

## Разбор решения

Обычно меню раскрывают плавно одним из трёх способов:

- JavaScript считает конечную высоту меню в пикселях, а CSS анимирует [`height`](/css/height/) от `0px` до неё.
- Содержимое оборачивают в грид и анимируют [`grid-template-rows`](/css/grid-template-rows/) от `0fr` к `1fr`. Это работает во всех браузерах, но требует лишней обёртки.
- Свойство `interpolate-size` разрешает анимировать `height: auto`, но пока работает не во всех браузерах.

Обойдёмся без расчётов и обёрток: анимируем высоту строки через единицу `lh`.

У приёма с `lh` есть ограничение. Он сворачивает только то, что зависит от высоты строки: текст и отступы в `lh`. Иконки, картинки и отступы в пикселях не схлопнутся. Для такого меню берите приём с гридом.

### Разметка

Разметка может быть другой: вложенные списки, [`<details>`](/html/details/) или любой другой элемент. Нам хватит кнопки и списка ссылок, который станет выпадающим меню.

Для раскрытия меню лучше всего подходит кнопка [`<button>`](/html/button/). Браузер сам вызывает у неё событие `click` по <kbd>Enter</kbd> и <kbd>Space</kbd>, а [скринридеры](/a11y/screenreaders/) объявят пользователю, что это кнопка. Отдельный обработчик клавиш не нужен.

Кнопке понадобятся класс и два ARIA-атрибута:

- `aria-expanded` сообщает вспомогательным технологиям, свёрнуто меню или развёрнуто.
- [`aria-controls`](/a11y/aria-controls/) связывает кнопку и список на уровне разметки. Он необязателен, и скринридеры его почти не озвучивают, но он и не мешает.

```html
<button
  class="button"
  aria-expanded="false"
  aria-controls="list"
>
  Меню
</button>
```

Ниже разместим список ссылок. Кнопка и меню должны идти в разметке друг за другом: стили используют селектор [последующего элемента](/css/combined-selectors/#posleduyushchie-.element1-~-.element2).

```html
<ul class="menu" id="list">
  <li class="menu-item">
    <a href="#" class="menu-link">Винни-Пух</a>
  </li>
  <li class="menu-item">
    <a href="#" class="menu-link">Тигра</a>
  </li>
  <li class="menu-item">
    <a href="#" class="menu-link">Пятачок</a>
  </li>
</ul>
```

Обернём кнопку и меню в общего родителя, чтобы разместить их по центру страницы. На работу меню обёртка не влияет.

```html
<div class="container">
  <button
    class="button"
    aria-expanded="false"
    aria-controls="list"
  >
    Меню
  </button>

  <ul class="menu" id="list">
    <li class="menu-item">
      <a href="#" class="menu-link">Винни-Пух</a>
    </li>
    <li class="menu-item">
      <a href="#" class="menu-link">Тигра</a>
    </li>
    <li class="menu-item">
      <a href="#" class="menu-link">Пятачок</a>
    </li>
  </ul>
</div>
```

### JavaScript

Чтобы всё заработало, понадобится пара строк JavaScript-кода. По первому клику скрипт добавляет кнопке класс `.active`, а по второму убирает. Если переименуете класс, поменяйте имя и в стилях.

Находим в разметке нужный элемент при помощи [`querySelector()`](/js/query-selector/) и добавляем обработчик события клика с помощью [`addEventListener()`](/js/element-addeventlistener/).

Для переключения класса туда-сюда отлично подходит метод [`classList.toggle()`](/js/element-classlist/#classlist.toggle). А [тернарный оператор](/js/ternary-operator/) поможет переключать значения `aria-expanded` с `true` на `false` и обратно в зависимости от наличия класса у кнопки.

```js
const button = document.querySelector('.button')

button.addEventListener('click', () => {
  button.classList.toggle('active')
  const isOpen = button.classList.contains('active')

  button.setAttribute(
    'aria-expanded',
    isOpen ? 'true' : 'false'
  )
})
```

### Стили

В решении используем единицу `lh`. Она равна текущей высоте строки, то есть значению свойства [`line-height`](/css/line-height/). В закрытом меню `line-height: 0`. Тогда строки текста схлопываются, а отступы в `lh` становятся нулевыми, например вертикальный `padding: 0.5lh` у ссылок.

Для анимации важны эти строчки:

```css
.menu {
  margin-block: 0.5lh 0;
  padding: 0;
  list-style: none;
  overflow: hidden;
  line-height: 0;
  transition: line-height 0.5s;
}

.menu-item {
  overflow: hidden;
}

.button.active ~ .menu {
  line-height: 1.2;
}
```

Начальное значение `line-height` — `normal`. Браузеры обычно превращают его примерно в `1.2`, но точное число зависит от шрифта. Поэтому для открытого состояния указывайте именно число. Между `normal` и числом плавного перехода нет. Это касается и ключевого слова [`initial`](/css/global-keywords/), которое для `line-height` равно `normal`. `transition` не сработает, и высота строки сменится сразу.

Важно задать для `.menu` [`overflow: hidden`](/css/overflow/), чтобы в закрытом состоянии не был виден текст пунктов меню. У каждого пункта `.menu-item` тоже стоит `overflow: hidden`. Он обрезает текст по границам пункта, иначе при сжатии строки наезжают друг на друга.

У списка сбросим стандартные отступы и маркеры свойствами [`padding`](/css/padding/) и [`list-style`](/css/list-style/). Нижний отступ у [`<ul>`](/html/ul/) браузер задаёт в `em`, поэтому он не схлопнется вместе с меню. Обнулим его свойством [`margin-block`](/css/margin/).

Верхний отступ зададим в `lh`, чтобы он плавно вырастал вместе с меню. Но это дело вкуса.

Плавность даёт свойство [`transition`](/css/transition/). С его помощью высота строк меняется не резко, а плавно, за полсекунды. Посмотрим, что получилось:

<iframe title="Плавное выпадающее меню без анимации цвета" src="demos/no-color-transition/" height="450"></iframe>

Сейчас при закрытии видны буквы, обрезанные сверху и снизу, и получается грязно.

Спрячем текст цветом. В закрытом меню он будет [`transparent`](/css/web-colors/#transparent), а в открытом станет [`currentColor`](/css/web-colors/#currentcolor), то есть цветом, заданным родителю. В `transition` добавим [`color`](/css/color/) с той же длительностью в полсекунды. Теперь текст плавно появляется и исчезает вместе с меню. Чистота и красота!

Ссылкам нужен `color: inherit`. Без него у них останется цвет ссылок из стилей браузера, и прозрачность меню до них не дойдёт.

```css
.menu {
  margin-block: 0.5lh 0;
  overflow: hidden;
  line-height: 0;
  color: transparent;
  transition: line-height 0.5s, color 0.5s;
}

.button.active ~ .menu {
  line-height: 1.2;
  color: currentColor;
}

.menu-link {
  color: inherit;
}
```

Так выглядит меню с анимацией цвета:

<iframe title="Плавное выпадающее меню без inert" src="demos/final-no-tab/" height="450"></iframe>

### Навигация с клавиатуры

Сейчас, даже если меню закрыто, на ссылки из него можно попасть при помощи <kbd>Tab</kbd>. Это не лучшее поведение. Нужно «скрывать» меню от клавиатурной навигации, не только визуально.

Для этого добавим закрытому меню атрибут `inert`. Он убирает элемент и всё его содержимое из порядка фокуса и из [дерева доступности](/a11y/a11y-tree/). На ссылки нельзя попасть клавишей <kbd>Tab</kbd> или кликнуть по ним, а скринридеры не зачитают пункты меню.

Раньше для этого ставили [`aria-hidden="true"`](/a11y/aria-hidden/) на список и [`tabindex="-1"`](/html/tabindex/) на каждую ссылку. С `inert` достаточно одного атрибута на родителе, сколько бы ссылок ни было внутри.

На внешний вид `inert` не влияет, поэтому анимация закрытия доиграет до конца.

При открытии меню скрипт снимает `inert`, а при закрытии возвращает. Для этого удобно использовать одноимённое DOM-свойство `menu.inert`.

Атрибут `aria-expanded` на кнопке по-прежнему нужен. `inert` прячет пункты меню, но не сообщает, что меню свёрнуто. Об этом скринридер узнаёт только из `aria-expanded`. Так устроен паттерн раскрывающегося блока ([Disclosure](https://www.w3.org/WAI/ARIA/apg/patterns/disclosure/)) из руководства по [WAI-ARIA](/a11y/aria-intro/).

В разметке у списка появляется атрибут `inert`:

```html
<ul class="menu" id="list" inert>
```

```js
const button = document.querySelector('.button')
const menu = document.querySelector('.menu')

button.addEventListener('click', () => {
  button.classList.toggle('active')
  const isOpen = button.classList.contains('active')

  button.setAttribute(
    'aria-expanded',
    isOpen ? 'true' : 'false'
  )
  menu.inert = !isOpen
})
```

Теперь закрытое меню не ловит фокус с клавиатуры:

<iframe title="Плавное выпадающее меню" src="demos/final/" height="450"></iframe>

### Финальный код

```html
<div class="container">
  <button
    class="button"
    aria-expanded="false"
    aria-controls="list"
  >
    Меню
  </button>

  <ul class="menu" id="list" inert>
    <li class="menu-item">
      <a href="#" class="menu-link">Винни-Пух</a>
    </li>
    <li class="menu-item">
      <a href="#" class="menu-link">Тигра</a>
    </li>
    <li class="menu-item">
      <a href="#" class="menu-link">Пятачок</a>
    </li>
  </ul>
</div>
```

```css
.button {
  inline-size: 100%;
  padding: 0.5lh 1.5lh;
  font: inherit;
  color: currentColor;
  background-color: #f28482;
  border: none;
  cursor: pointer;
}

.button:hover,
.button:focus-visible {
  background-color: #f5cac3;
}

.menu {
  position: relative;
  display: grid;
  margin-block: 0.5lh 0;
  padding: 0;
  list-style: none;
  background-color: #f28482;

  overflow: hidden;
  line-height: 0;
  color: transparent;
  transition: line-height 0.5s, color 0.5s;
}

.menu-item {
  overflow: hidden;
}

.menu-link {
  display: block;
  padding: 0.5lh 80px;
  color: inherit;
  text-decoration: none;
}

.menu-link:hover,
.menu-link:focus-visible {
  background-color: #f5cac3;
}

.button.active ~ .menu {
  line-height: 1.2;
  color: currentColor;
}
```

```js
const button = document.querySelector('.button')
const menu = document.querySelector('.menu')

button.addEventListener('click', () => {
  button.classList.toggle('active')
  const isOpen = button.classList.contains('active')

  button.setAttribute(
    'aria-expanded',
    isOpen ? 'true' : 'false'
  )
  menu.inert = !isOpen
})
```

<iframe title="Плавное выпадающее меню" src="demos/final/" height="450"></iframe>
