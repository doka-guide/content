---
title: "`:target`"
description: "Управляет стилем элемента, на который ссылается якорная ссылка."
baseline:
  - group: target
    features:
      - css.selectors.target
authors:
  - bellabzhu
contributors:
  - drakesbot12
related:
  - css/pseudoclasses
  - css/id-selector
  - html/a
tags:
  - doka
---

## Кратко

[Псевдокласс](/css/pseudoclasses/) `:target` выбирает элемент, на который указывает [фрагмент URL](/tools/url/) — часть адреса после символа `#`.

С ним можно менять вид элемента, к которому пользователь перешёл по [якорной ссылке](/html/a/).

Например, если открыт адрес `https://doka.guide/css/target/#example`, браузер найдёт элемент с [`id`](/html/global-attrs/) `example` и применит к нему стили из селектора `:target`.

## Пример

Сделаем переключатель секций. На экране видна только та секция, на которую ведёт ссылка из меню.

```html
<nav>
  <a href="#html">HTML</a>
  <a href="#css">CSS</a>
  <a href="#js">JS</a>
</nav>

<section id="html">
  <h2>HTML</h2>
</section>

<section id="css">
  <h2>CSS</h2>
</section>

<section id="js">
  <h2>JavaScript</h2>
</section>
```

```css
section {
  display: none;
}

section:target {
  display: block;
}
```

<iframe title="Пример работы :target" src="demos/basic/" height="360"></iframe>

## Как пишется

После селектора ставим двоеточие и указываем псевдокласс `target`.

```css
.title {
  color: black;
}

.title:target {
  color: pink;
}
```

Можно использовать `:target` с [псевдоэлементами](/css/pseudoelements/):

```css
p:target::before {
  content: "►";
  color: yellow;
  margin-right: 0.25em;
}
```

С [комбинатором потомка](/css/combined-selectors/) — тогда стили получат элементы внутри цели:

```css
article:target h2 {
  color: crimson;
}
```

И с псевдоклассом [`:not()`](/css/not/). Например, так можно приглушить все секции, кроме целевой:

```css
section:not(:target) {
  opacity: 0.5;
}
```

## Как понять

При загрузке страницы и при переходе по якорю браузер берёт фрагмент URL после символа `#` и ищет элемент с таким же значением атрибута `id`. Например, для адреса `https://example.com/help/#installation` целевым элементом станет:

```html
<section id="installation">
  Инструкция по установке
</section>
```

Такой элемент считается текущей целью документа и совпадает с селектором `:target`. Браузер не добавляет элементу класс, а считает, что элемент подходит под псевдокласс.

Если пользователь перейдёт по другому якорю, под `:target` попадёт новый элемент. Если в URL нет фрагмента или элемент не найден, `:target` не совпадает ни с одним элементом страницы.

## Подсказки

💡 `:target` удобно использовать для подсветки разделов длинных статей после перехода по оглавлению. Чтобы пользователь сразу заметил цель, добавьте ей [анимацию](/css/animation/):

```css
:target {
  animation: highlight 1s ease;
}

@keyframes highlight {
  from {
    background-color: #ffec99;
  }

  to {
    background-color: transparent;
  }
}
```

💡 Часто его применяют вместе с [плавной прокруткой](/css/scroll-behavior/). Включайте её, только если пользователь [не просил уменьшить анимацию](/a11y/prefers-reduced-motion/):

```css
@media (prefers-reduced-motion: no-preference) {
  html {
    scroll-behavior: smooth;
  }
}
```

💡 С помощью `:target` можно сделать вкладки, аккордеоны или модальные окна без JavaScript. Но у таких интерфейсов есть проблемы:

- нет атрибутов [`aria-expanded`](/a11y/aria-expanded/) и [`aria-selected`](/a11y/aria-selected/);
- фокус не переходит в модальное окно;
- клавиша <kbd>Esc</kbd> не закрывает модальное окно;
- каждый клик добавляет запись в историю, и кнопка «Назад» листает вкладки.

Для аккордеона лучше подойдёт [`<details>`](/html/details/), а для модального окна — [`<dialog>`](/html/dialog/).

💡 Целью может стать любой элемент с подходящим `id`, а не только заголовки и секции.

💡 Методы [`history.pushState()` и `history.replaceState()`](/js/window-history/) меняют адрес, но не меняют цель. Если роутер приложения работает через них, `:target` не переключится.

💡 Стили `:target` можно проверить без перехода по ссылке. В Chrome DevTools выберите элемент на вкладке Elements, на панели Styles нажмите `:hov` и отметьте `:target`.
