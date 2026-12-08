---
title: "Разноцветный текст"
description: "Один цвет для текста — это прошлый век. Красим в разные!"
authors:
  - furtivite
contributors:
  - solarrust
related:
  - css/background-image
  - recipes/dragndrop-upload
  - css/background-clip
tags:
  - article
---

## Задача

Нужно покрасить текст в разные цвета, например в радужный градиент. Но как это сделать, если свойство [`color`](/css/color/) может принимать только один цвет?

## Готовое решение

```css
h1 {
  background-image:
    linear-gradient(250deg,
      #B06FE0 0%,
      #FD1D1D 50%,
      #FCB045 100%
    );
  background-clip: text;
  color: transparent;
}
```

<iframe title="Радужный текст" src="demos/rainbow/" height="450"></iframe>

## Разбор решения

Напишем текст:

```html
<h1>Привет, мир!</h1>
```

Чтобы сделать разноцветный фон, понадобится свойство [`background-image`](/css/background-image/). Свойство [`background-color`](/css/background-color/) не подходит, потому что оно не поддерживает градиенты.

Добавим стилей:

```css
body {
  color: white;
}
h1 {
  background-image:
    linear-gradient(250deg,
      #B06FE0 0%,
      #FD1D1D 50%,
      #FCB045 100%
    );
}
```

Теперь текст визуально находится поверх разноцветного фона:

<iframe title="Белый текст на разноцветном фоне" src="demos/step-1/" height="450"></iframe>

Фон занимает весь блок `h1`. В обычном потоке этот блок растягивается на всю ширину родителя. Под короткий текст тогда попадёт только часть градиента. Чтобы этого не случилось, сузьте заголовок: [`width: fit-content`](/css/width/).

В демке это не нужно: `body` там флекс-контейнер, и заголовок уже сжат до ширины текста.

Затем превратим текст в трафарет. Для этого понадобится свойство [`background-clip`](/css/background-clip/) со значением `text`.

```css
h1 {
  ...
  background-clip: text;
}
```

<iframe title="Белый текст на чёрном фоне" src="demos/step-2/" height="450"></iframe>

Значение `text` без префикса работает в Firefox 49, Safari 14 и Chrome 120 (с декабря 2023 года). Более старым версиям Chrome, других браузеров на основе Chromium и Safari нужен вендорный префикс: `-webkit-background-clip: text`.

В Firefox трафарет может работать плохо, если у фона [`background-attachment: fixed`](/css/background-attachment/) или если фон состоит из нескольких слоёв с разными значениями `background-clip`.

Теперь градиент виден только под буквами. Но его закрывает белая заливка букв: цвет текста по-прежнему наследуется от `body`. Сделаем текст прозрачным, а правило для `body` уберём: оно больше ни на что не влияет. Получаем вот такой результат:

```css
h1 {
  background-image:
    linear-gradient(250deg,
      #B06FE0 0%,
      #FD1D1D 50%,
      #FCB045 100%
    );
  background-clip: text;
  color: transparent;
}
```

<iframe title="Радужный текст" src="demos/rainbow/" height="450"></iframe>

## А если не градиент?

Таким же образом можно поставить фоном для текста любое изображение. Добавьте и `background-color`. Этот цвет тоже обрежется по тексту, и заголовок будет виден, пока картинка не загрузилась:

```css
h1 {
  background-color: #FCB045;
  background-image: url("background.jpg");
  background-clip: text;
  color: transparent;
}
```

<iframe title="Текст с фоном-картинкой" src="demos/sunshine/" height="450"></iframe>

Главное — не забывать, что каждый цвет текста должен контрастировать с фоном страницы, чтобы текст было удобно читать.

Ещё проверьте выделенный текст. В Chrome подсветка выделения закрывает градиент в буквах, а заливка самих букв прозрачная. Поэтому выделенный текст почти пропадает. Firefox и Safari рисуют выделение по-своему. Чтобы выделение везде выглядело одинаково и читалось, задайте ему непрозрачный цвет текста через псевдоэлемент [`::selection`](/css/selection/):

```css
h1::selection {
  color: #FFFFFF;
  background-color: #282A2E;
}
```

Safari на iOS не поддерживает псевдоэлемент `::selection`.
