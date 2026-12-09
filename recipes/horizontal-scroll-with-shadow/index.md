---
title: "Горизонтальный скролл с тенями"
description: "Подсказываем тенями у краёв ленты, что за ними есть ещё карточки"
authors:
  - punkmachine
  - solarrust
contributors:
  - skorobaeus
keywords:
  - горизонтальный скролл
  - тени при прокрутке
  - scroll shadow
  - карусель
related:
  - css/linear-gradient
  - css/pointer-events
  - js/element-classlist
tags:
  - article
---

## Задача

Карточки товаров, теги и сторис часто выстраивают в ленту и прокручивают по горизонтали. На телефоне полосу прокрутки почти не видно. Пользователь не догадывается, что за краем экрана есть ещё карточки.

Подскажем ему тенями. Тень у правого края показывает, что лента продолжается. Как только ленту прокрутили, появляется тень слева. Доехали до конца — правая тень пропадает.

## Готовое решение

Разметка: обёртка, лента с карточками и два блока для теней.

```html
<div class="feed">
  <div class="feed__list">
    <div></div>
    <div></div>
    <div></div>
    <div></div>
    <div></div>
  </div>

  <div class="feed__shadow feed__shadow--left"></div>
  <div class="feed__shadow feed__shadow--right"></div>
</div>
```

Стили:

```css
.feed {
  position: relative;
  max-width: 600px;
  overflow: hidden;
}

.feed__list {
  display: flex;
  gap: 25px;
  padding-block-end: 25px;
  overflow-x: scroll;
}

.feed__list div {
  min-width: 200px;
  height: 200px;
  flex-shrink: 0;
}

.feed__shadow {
  position: absolute;
  top: 0;
  width: 50px;
  height: 200px;
  pointer-events: none;
  transition: opacity 0.2s;
}

.feed__shadow--left {
  left: 0;
  background: linear-gradient(
    to right,
    rgb(0 0 0 / 0.5),
    transparent
  );
}

.feed__shadow--right {
  right: 0;
  background: linear-gradient(
    to left,
    rgb(0 0 0 / 0.5),
    transparent
  );
}

.feed__shadow--hidden {
  opacity: 0;
}
```

Скрипт:

```js
const container = document.querySelector('.feed__list')
const shadowLeft = document.querySelector('.feed__shadow--left')
const shadowRight = document.querySelector(
  '.feed__shadow--right'
)

function updateShadows() {
  const scrollLeft = container.scrollLeft
  const maxScrollLeft =
    container.scrollWidth - container.clientWidth

  shadowLeft.classList.toggle(
    'feed__shadow--hidden',
    scrollLeft <= 10
  )
  shadowRight.classList.toggle(
    'feed__shadow--hidden',
    scrollLeft >= maxScrollLeft - 10
  )
}

container.addEventListener('scroll', updateShadows)
window.addEventListener('resize', updateShadows)

updateShadows()
```

Прокрутите ленту в демке и посмотрите, как появляются и пропадают тени:

<iframe title="Горизонтальный скролл с тенями" src="demos/result/" height="380"></iframe>

## Разбор решения

### Разметка

Обёртка `.feed` — окно, через которое видна часть ленты. Внутри лежит сама лента `.feed__list` с карточками.

Тени — два пустых блока рядом с лентой, а не внутри неё. Карточки прокручиваются, а тени стоят на месте у краёв обёртки.

### Стили

Обёртка не шире 600 пикселей, а на узком экране сжимается до ширины родителя.

Ленту выстраиваем в ряд с помощью [флексбокса](/css/flexbox-guide/). Пять карточек не помещаются в ленту, и появляется прокрутка. Её включает [`overflow-x: scroll`](/css/overflow/). Отступ `padding-block-end` отодвигает полосу прокрутки от карточек.

Ширину карточки задаёт `min-width: 200px`: уже минимальной ширины флекс-элемент не сожмётся. [`flex-shrink: 0`](/css/flex-shrink/) — запасной запрет на сжатие. Он пригодится, если вместо `min-width` вы зададите карточке `width`.

Тени позиционируем абсолютно относительно обёртки: у неё стоит [`position: relative`](/css/position/). Каждая тень шириной 50 пикселей, а высотой с карточку. Так тень не закрывает полосу прокрутки.

Саму тень рисует [`linear-gradient()`](/css/linear-gradient/): от полупрозрачного чёрного у края к прозрачному.

Тени лежат поверх карточек. Без [`pointer-events: none`](/css/pointer-events/) они перехватят клики и касания. У краёв ленты карточку было бы не нажать, а ленту — не прокрутить пальцем. С этим свойством события проходят сквозь тень к карточкам.

Ненужную тень прячем через [`opacity: 0`](/css/opacity/), а не [`display: none`](/css/display/). Так тень появляется и пропадает плавно: переход задаёт [`transition`](/css/transition/).

В демке мы ещё покрасили полосу прокрутки в цвета Доки. Как это сделать, читайте в статье «[`scrollbar-color`](/css/scrollbar-color/)».

### Скрипт

Тени переключает функция `updateShadows()`. Она сравнивает, насколько ленту прокрутили и насколько её вообще можно прокрутить. Для этого нужны три свойства ленты:

- `scrollLeft` — на сколько пикселей лента ушла за левый край;
- `scrollWidth` — ширина всего содержимого ленты вместе со скрытой частью;
- `clientWidth` — видимая ширина ленты.

Разница `scrollWidth - clientWidth` — самое большое значение `scrollLeft`. Пока лента в начале, прячем левую тень. Когда доехали до конца, прячем правую.

Запас в 10 пикселей нужен по двум причинам. Тень пропадает чуть раньше края, когда она уже не нужна. А ещё на экранах высокой плотности и при масштабе страницы не 100 % `scrollLeft` бывает дробным. Без запаса точного совпадения с концом ленты можно и не дождаться.

Класс переключаем через [`classList.toggle()`](/js/element-classlist/) со вторым аргументом. Если условие истинно, класс добавится, если ложно — удалится.

Функцию вызываем в трёх случаях:

- на каждую прокрутку ленты — событие [`scroll`](/js/element-scroll/);
- при изменении размера окна — событие `resize`: видимая ширина ленты меняется, и тень может стать лишней;
- один раз сразу после загрузки, иначе при открытии страницы видны обе тени.

