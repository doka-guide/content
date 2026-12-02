---
title: "Тултип"
description: "Верстаем статичный и адаптивный тултип."
authors:
  - akhmadullin
contributors:
  - solarrust
keywords:
  - tooltip
  - intersection observer
  - popover
  - css anchor positioning
  - interestfor
  - anchored
related:
  - a11y/role-tooltip
  - html/popover
  - js/intersection-observer
tags:
  - article
---

## Задача

Тултип — небольшая всплывающая подсказка с дополнительной информацией о функциях интерактивного элемента. Появляется при наведении курсора на элемент или взаимодействии с ним с клавиатуры. Это распространённый паттерн в веб-интерфейсах.

Тултип полезен, когда у элемента нет подписи, только иконка. Или когда нужно подробнее раскрыть его назначение.

Тултип может быть двух типов:

- статичный — будет показываться только с одной, заранее выбранной, стороны;
- адаптивный — будет появляться сверху, справа, снизу и слева от элемента в зависимости от наличия свободного места на экране.

В статье разберём пять способов создания тултипа:

1. Статичный.
1. Адаптивный на основе [Intersection Observer](/js/intersection-observer/).
1. Адаптивный на основе [Popover API](/html/popover/) и [CSS Anchor Positioning](/css/anchor-positioning-guide/).
1. Адаптивный без JavaScript на основе атрибута `interestfor`.
1. Адаптивный с одним хвостиком на основе [anchored-запросов](/css/container/).

Четвёртый способ пока работает только в Chrome и Edge. В пятом только в них у тултипа появится хвостик.

## Статичный

### Готовое решение

Для начала создадим HTML-разметку со всеми нужными элементами:

```html
<div
  class="tooltip-container"
>
  <button
    class="button tooltip-anchor"
    id="tooltip-anchor"
    aria-describedby="tooltip"
  >
    ❤️
  </button>
  <div
    class="tooltip hidden"
    role="tooltip"
    id="tooltip"
    data-position="top"
  >
    Добавить в «Избранное»
  </div>
</div>
```

Внешнее оформление тултипа и элемента, к которому он привязан, опишем с помощью следующих [CSS-правил](/css/css-rule/):

```css
.button {
  display: block;
  min-width: 210px;
  border: 2px solid transparent;
  border-radius: 6px;
  padding: 9px 15px;
  color: #000000;
  font-size: inherit;
  font-weight: 300;
  font-family: inherit;
  transition: background-color 0.15s ease-in;
  cursor: pointer;
  background-color: #C56FFF;
}

.button:hover {
  background-color: #FFFFFF;
}

.button:focus-visible {
  border: 2px solid #FFFFFF;
  outline: none;
}

.button:focus {
  border: 2px solid #FFFFFF;
  outline: none;
}

@media (width < 768px) {
  .button {
    min-width: 60px;
  }
}

.tooltip-container {
  position: relative;
  display: inline-block;
}

.tooltip {
  position: absolute;
  width: max-content;
  max-width: 300px;
  padding: 10px 40px;
  background-color: #FFFFFF;
  color: #000000;
  text-align: center;
}

.tooltip::after {
  content: '';
  position: absolute;
  border: 7px solid transparent;
}

.tooltip[data-position=top] {
  bottom: calc(100% + 14px);
  left: 50%;
  translate: -50% 0;
}

.tooltip[data-position=top]::after {
  bottom: -14px;
  left: 50%;
  translate: -50% 0;
  border-top-color: #FFFFFF;
}

.tooltip[data-position=bottom] {
  top: calc(100% + 14px);
  left: 50%;
  translate: -50% 0;
}

.tooltip[data-position=bottom]::after {
  top: -14px;
  left: 50%;
  translate: -50% 0;
  border-bottom-color: #FFFFFF;
}

.tooltip[data-position=right] {
  left: calc(100% + 14px);
  top: 50%;
  translate: 0 -50%;
  max-width: 200px;
}

.tooltip[data-position=right]::after {
  left: -14px;
  top: 50%;
  translate: 0 -50%;
  border-right-color: #FFFFFF;
}

.tooltip[data-position=left] {
  right: calc(100% + 14px);
  top: 50%;
  translate: 0 -50%;
  max-width: 200px;
}

.tooltip[data-position=left]::after {
  right: -14px;
  top: 50%;
  translate: 0 -50%;
  border-left-color: #FFFFFF;
}

.hidden {
  visibility: hidden;
}
```

Реализуем отображение и скрытие тултипа с помощью JavaScript-методов:

```javascript
const tooltip = document.querySelector('#tooltip')
const tooltipAnchor = document.querySelector('#tooltip-anchor')

const showTooltip = () => {
  tooltip.classList.remove('hidden')
}

const hideTooltip = () => {
  tooltip.classList.add('hidden')
}

tooltipAnchor.addEventListener('mouseenter', showTooltip)
tooltipAnchor.addEventListener('focus', showTooltip)

tooltipAnchor.addEventListener('mouseleave', hideTooltip)
tooltipAnchor.addEventListener('blur', hideTooltip)

tooltipAnchor.addEventListener('keydown', (event) => {
  if (event.key === 'Escape') {
    hideTooltip()
  }
})
```

<iframe title="Статичный тултип, открывающийся сверху" src="demos/static-top/" height="480"></iframe>

Статичный тултип может показываться с одной из четырёх сторон, но сторона должна быть выбрана заранее. «На лету» статичный тултип не сможет подстроиться под изменения на экране. Он будет продолжать показываться с выбранной стороны, даже если она скрыта за вьюпортом.

<iframe title="Четыре статичных тултипа, открывающихся с одной, заранее выбранной стороны" src="demos/static-four-sides/" height="480"></iframe>

### Разбор решения

В качестве интерактивного элемента будем использовать [кнопку](/html/button/), а с помощью атрибута [`aria-describedby`](/a11y/aria-describedby/) свяжем её с тултипом.

За основу тултипа возьмём [`<div>`](/html/div/). Добавим ему роль [`tooltip`](/a11y/role-tooltip/), чтобы вспомогательные технологии понимали назначение элемента.

Обернём кнопку и тултип в контейнер: относительно него расположим тултип.

#### Разметка

```html
<div
  class="tooltip-container"
>
  <button
    class="button tooltip-anchor"
    id="tooltip-anchor"
    aria-describedby="tooltip"
  >
    ❤️
  </button>
  <div
    class="tooltip hidden"
    role="tooltip"
    id="tooltip"
    data-position="top"
  >
    Добавить в «Избранное»
  </div>
</div>
```

#### Стили

Сделаем контейнер [строчно-блочным](/css/display/) и зададим для свойства [`position`](/css/position/) значение `relative`. Это позволит позиционировать тултип относительно кнопки.

```css
.tooltip-container {
  position: relative;
  display: inline-block;
}
```

Опишем базовые стили для тултипа и его хвостика.

```css
.tooltip {
  position: absolute;
  width: max-content;
  max-width: 300px;
  padding: 10px 40px;
  background-color: #FFFFFF;
  color: #000000;
  text-align: center;
}

/* Хвостик тултипа */
.tooltip::after {
  content: '';
  position: absolute;
  border: 7px solid transparent;
}
```

Зададим стили для каждого из четырёх положений.

```css
/* Тултип сверху */
.tooltip[data-position=top] {
  bottom: calc(100% + 14px);
  left: 50%;
  translate: -50% 0;
}

/* Хвостик тултипа сверху */
.tooltip[data-position=top]::after {
  bottom: -14px;
  left: 50%;
  translate: -50% 0;
  border-top-color: #FFFFFF;
}

/* Тултип снизу */
.tooltip[data-position=bottom] {
  top: calc(100% + 14px);
  left: 50%;
  translate: -50% 0;
}

/* Хвостик тултипа снизу */
.tooltip[data-position=bottom]::after {
  top: -14px;
  left: 50%;
  translate: -50% 0;
  border-bottom-color: #FFFFFF;
}

/* Тултип справа */
.tooltip[data-position=right] {
  left: calc(100% + 14px);
  top: 50%;
  translate: 0 -50%;
  max-width: 200px;
}

/* Хвостик тултипа справа */
.tooltip[data-position=right]::after {
  left: -14px;
  top: 50%;
  translate: 0 -50%;
  border-right-color: #FFFFFF;
}

/* Тултип слева */
.tooltip[data-position=left] {
  right: calc(100% + 14px);
  top: 50%;
  translate: 0 -50%;
  max-width: 200px;
}

/* Хвостик тултипа слева */
.tooltip[data-position=left]::after {
  right: -14px;
  top: 50%;
  translate: 0 -50%;
  border-left-color: #FFFFFF;
}
```

Визуально скрывать тултип будем с помощью свойства [`visibility`](/css/visibility/).

```css
.hidden {
  visibility: hidden;
}
```

#### JavaScript

Для начала найдём все элементы, которые понадобятся нам для работы с тултипом: сам тултип и кнопку, к которой он привязан.

```javascript
const tooltip = document.querySelector('#tooltip')
const tooltipAnchor = document.querySelector('#tooltip-anchor')
```

Напишем функции для отображения и скрытия тултипа.

```javascript
const showTooltip = () => {
  tooltip.classList.remove('hidden')
}

const hideTooltip = () => {
  tooltip.classList.add('hidden')
}
```

Навесим на кнопку обработчики событий. Теперь она умеет показывать тултип при наведении курсора или фокусе с клавиатуры. Закрываться тултип будет, когда курсор уходит с кнопки или кнопка теряет фокус, а также при нажатии на клавишу <kbd>Escape</kbd>.

```javascript
tooltipAnchor.addEventListener('mouseenter', showTooltip)
tooltipAnchor.addEventListener('focus', showTooltip)

tooltipAnchor.addEventListener('mouseleave', hideTooltip)
tooltipAnchor.addEventListener('blur', hideTooltip)

tooltipAnchor.addEventListener('keydown', (event) => {
  if (event.key === 'Escape') {
    hideTooltip()
  }
})
```

## Адаптивный на основе Intersection Observer

Пользователь может по-разному взаимодействовать с интерфейсом. Он может вызвать всплывающую подсказку в начале страницы или пролистав её почти до конца. В этот момент статично заданное положение тултипа может быть скрыто за границами вьюпорта. Избежать подобной ситуации поможет тултип, который умеет адаптироваться под свободное место на экране.

Разберём рецепт адаптивного тултипа.

### Готовое решение

Опишем HTML-разметку:

```html
<div
  class="tooltip-container"
>
  <button
    class="button tooltip-anchor"
    id="tooltip-anchor"
    aria-describedby="tooltip"
  >
    ❤️
  </button>
  <div
    class="tooltip hidden"
    role="tooltip"
    id="tooltip"
    data-position="top"
  >
    Добавить в «Избранное»
  </div>
</div>
```

Добавим стилизацию:

```css
.button {
  display: block;
  min-width: 210px;
  border: 2px solid transparent;
  border-radius: 6px;
  padding: 9px 15px;
  color: #000000;
  font-size: inherit;
  font-weight: 300;
  font-family: inherit;
  transition: background-color 0.15s ease-in;
  cursor: pointer;
  background-color: #C56FFF;
}

.button:hover {
  background-color: #FFFFFF;
}

.button:focus-visible {
  border: 2px solid #FFFFFF;
  outline: none;
}

.button:focus {
  border: 2px solid #FFFFFF;
  outline: none;
}

@media (width < 768px) {
  .button {
    min-width: 60px;
  }
}

.tooltip-container {
  position: relative;
  display: inline-block;
}

.tooltip {
  position: absolute;
  width: max-content;
  max-width: 300px;
  padding: 10px 40px;
  background-color: #FFFFFF;
  color: #000000;
  text-align: center;
}

.tooltip::after {
  content: '';
  position: absolute;
  border: 7px solid transparent;
}

.tooltip[data-position=top] {
  bottom: calc(100% + 14px);
  left: 50%;
  translate: -50% 0;
}

.tooltip[data-position=top]::after {
  bottom: -14px;
  left: 50%;
  translate: -50% 0;
  border-top-color: #FFFFFF;
}

.tooltip[data-position=bottom] {
  top: calc(100% + 14px);
  left: 50%;
  translate: -50% 0;
}

.tooltip[data-position=bottom]::after {
  top: -14px;
  left: 50%;
  translate: -50% 0;
  border-bottom-color: #FFFFFF;
}

.tooltip[data-position=right] {
  left: calc(100% + 14px);
  top: 50%;
  translate: 0 -50%;
  max-width: 200px;
}

.tooltip[data-position=right]::after {
  left: -14px;
  top: 50%;
  translate: 0 -50%;
  border-right-color: #FFFFFF;
}

.tooltip[data-position=left] {
  right: calc(100% + 14px);
  top: 50%;
  translate: 0 -50%;
  max-width: 200px;
}

.tooltip[data-position=left]::after {
  right: -14px;
  top: 50%;
  translate: 0 -50%;
  border-left-color: #FFFFFF;
}

.hidden {
  visibility: hidden;
}
```

Реализуем методы отображения, скрытия и изменения положения тултипа:

```javascript
const tooltip = document.querySelector('#tooltip')
const tooltipAnchor = document.querySelector('#tooltip-anchor')

const showTooltip = () => {
  tooltip.classList.remove('hidden')
}

const hideTooltip = () => {
  tooltip.classList.add('hidden')
}

tooltipAnchor.addEventListener('mouseenter', showTooltip)
tooltipAnchor.addEventListener('focus', showTooltip)

tooltipAnchor.addEventListener('mouseleave', hideTooltip)
tooltipAnchor.addEventListener('blur', hideTooltip)

tooltipAnchor.addEventListener('keydown', (event) => {
  if (event.key === 'Escape') {
    hideTooltip()
  }
})

const defineTooltipPosition = (tooltipRect, visibleRect) => {
  if (tooltipRect.bottom > visibleRect.bottom) {
    return 'top'
  } else if (tooltipRect.right > visibleRect.right) {
    return 'left'
  } else if (tooltipRect.left < visibleRect.left) {
    return 'right'
  } else if (tooltipRect.top < visibleRect.top) {
    return 'bottom'
  } else {
    return 'top'
  }
}

const observerOptions = {
  root: document,
  rootMargin: '-20px',
  threshold: 1
}

const observerCallback = (entries) => {
  entries.forEach((entry) => {
    if (!entry.isIntersecting) {
      tooltip.dataset.position = defineTooltipPosition(
        entry.boundingClientRect,
        entry.intersectionRect
      )
    }
  })
}

const observer = new IntersectionObserver(
  observerCallback,
  observerOptions
)

observer.observe(tooltip)
```

Попробуйте зажать кнопку и перетащить её к разным краям вьюпорта — тултип сможет адаптироваться.

<iframe title="Адаптивный тултип на основе Intersection Observer" src="demos/adaptive-js/" height="480"></iframe>

### Разбор решения

#### Разметка и стили

Разметка и стили точно такие же, как в рецепте статичного тултипа. Повторно их разбирать не будем.

#### JavaScript

Методы отображения и скрытия тултипа идентичны методам статичного тултипа.

Разберём логику переноса тултипа в свободную область экрана.

Сперва опишем функцию, которая определяет положение тултипа. Если какая-то сторона тултипа близка к границе вьюпорта, начнём показывать его с противоположной стороны кнопки.

```javascript
const defineTooltipPosition = (tooltipRect, visibleRect) => {
  // Выходит за нижнюю границу — показываем сверху
  if (tooltipRect.bottom > visibleRect.bottom) {
    return 'top'
  // Выходит за правую — показываем слева
  } else if (tooltipRect.right > visibleRect.right) {
    return 'left'
  // Выходит за левую — показываем справа
  } else if (tooltipRect.left < visibleRect.left) {
    return 'right'
  // Выходит за верхнюю — показываем снизу
  } else if (tooltipRect.top < visibleRect.top) {
    return 'bottom'
  // Дефолтное положение — сверху
  } else {
    return 'top'
  }
}
```

Далее применим эту функцию внутри колбэка для `IntersectionObserver`.

```javascript
/*
  Отслеживаем приближение тултипа к границе вьюпорта меньше,
  чем на 20 пикселей
*/
const observerOptions = {
  root: document,
  rootMargin: '-20px',
  threshold: 1
}

const observerCallback = (entries) => {
  entries.forEach((entry) => {
    if (!entry.isIntersecting) {
      // Пересёк границу — обновляем положение тултипа
      tooltip.dataset.position = defineTooltipPosition(
        entry.boundingClientRect,
        entry.intersectionRect
      )
    }
  })
}

const observer = new IntersectionObserver(
  observerCallback,
  observerOptions
)

observer.observe(tooltip)
```

## Адаптивный на основе Popover API и CSS Anchor Positioning

В предыдущих рецептах мы управляли видимостью тултипа с помощью смены [CSS-классов](/css/class-selector/) и меняли расположение тултипа с помощью Intersection Observer.

Теперь то же самое можно сделать проще и с меньшим количеством JavaScript благодаря Popover API и CSS Anchor Positioning.

<aside>

☝️ CSS Anchor Positioning поддерживают все основные браузеры. Полностью рецепт работает:

- в Chrome и Edge со 144 версии;
- в Firefox со 148;
- в Safari с 26.

В Chrome и Edge со 129 по 143 версию и в Firefox 147 тултип может вылезти за границы вьюпорта. В этих версиях значения `top`, `bottom`, `left` и `right` у `position-area` работают с ошибкой. Если нужно поддержать более старые версии, используйте рецепт на основе Intersection Observer. Актуальную поддержку проверяйте на [Can I use](https://caniuse.com/css-anchor-positioning).

</aside>

### Готовое решение

Для начала создадим HTML-разметку со всеми нужными элементами:

```html
<button
  class="button tooltip-anchor"
  id="tooltip-anchor"
  aria-describedby="tooltip"
>
  ❤️
</button>
<div
  class="tooltip"
  id="tooltip"
  role="tooltip"
  popover="manual"
>
  <div class="tooltip-content">
    Добавить в «Избранное»
  </div>
</div>
```

Внешнее оформление тултипа и его умение адаптироваться под местоположение элемента, к которому он привязан, опишем с помощью следующих CSS-правил:

```css
.button {
  display: block;
  min-width: 210px;
  border: 2px solid transparent;
  border-radius: 6px;
  padding: 9px 15px;
  color: #000000;
  font-size: inherit;
  font-weight: 300;
  font-family: inherit;
  transition: background-color 0.15s ease-in;
  cursor: pointer;
  background-color: #C56FFF;
}

.button:hover {
  background-color: #FFFFFF;
}

.button:focus-visible {
  border: 2px solid #FFFFFF;
  outline: none;
}

.button:focus {
  border: 2px solid #FFFFFF;
  outline: none;
}

@media (width < 768px) {
  .button {
    min-width: 60px;
  }
}

.tooltip-anchor {
  anchor-name: --button-el;
}

.tooltip {
  inset: unset;
  margin: 0;
  max-width: 300px;
  bottom: 10px;
  padding: 10px 40px;
  background-color: #FFFFFF;
  color: #000000;
  text-align: center;
  position-anchor: --button-el;
  position-area: top;
  position-try-fallbacks: --bottom, --left, --right;
  anchor-name: --tooltip-el;
}

@position-try --bottom {
  position-area: bottom;
  bottom: unset;
  top: 10px;
}

@position-try --left {
  position-area: left;
  max-width: 200px;
  bottom: unset;
  right: 10px;
}

@position-try --right {
  position-area: right;
  max-width: 200px;
  bottom: unset;
  left: 10px;
}

.tooltip-content {
  background-color: inherit;
}

.tooltip::before,
.tooltip::after,
.tooltip .tooltip-content::before,
.tooltip .tooltip-content::after {
  position-anchor: --button-el;
  content: '';
  position: fixed;
  background-color: inherit;
  margin: auto;
}

.tooltip::before,
.tooltip::after {
  left: anchor(--button-el start);
  right: anchor(--button-el end);
  width: 10px;
  max-height: 10px;
}

.tooltip::before {
  top: anchor(--button-el end);
  bottom: anchor(--tooltip-el start);
  translate: 0 7px;
  rotate: 45deg;
}

.tooltip::after {
  top: anchor(--tooltip-el end);
  bottom: anchor(--button-el start);
  translate: 0 -7px;
  rotate: 45deg;
}

.tooltip .tooltip-content::before,
.tooltip .tooltip-content::after {
  top: anchor(--button-el start);
  bottom: anchor(--button-el end);
  height: 10px;
  max-width: 10px;
}

.tooltip .tooltip-content::before {
  left: anchor(--button-el end);
  right: anchor(--tooltip-el start);
  translate: 7px;
  rotate: 45deg;
}

.tooltip .tooltip-content::after {
  left: anchor(--tooltip-el end);
  right: anchor(--button-el start);
  translate: -7px;
  rotate: 45deg;
}
```

Реализуем отображение и скрытие тултипа с помощью JavaScript-методов:

```javascript
const tooltip = document.querySelector('#tooltip')
const tooltipAnchor = document.querySelector('#tooltip-anchor')

const showTooltip = () => {
  tooltip.showPopover()
}

const hideTooltip = () => {
  tooltip.hidePopover()
}

tooltipAnchor.addEventListener('mouseenter', showTooltip)
tooltipAnchor.addEventListener('focus', showTooltip)

tooltipAnchor.addEventListener('mouseleave', hideTooltip)
tooltipAnchor.addEventListener('blur', hideTooltip)

tooltipAnchor.addEventListener('keydown', (event) => {
  if (event.key === 'Escape') {
    hideTooltip()
  }
})
```

Попробуйте зажать кнопку мышью и перетащить её к разным краям вьюпорта — тултип сможет адаптироваться. Пока тултип открыт, браузер держит последнее удачное положение. Если вернуть кнопку в центр, тултип встанет наверх только при следующем показе.

В демке у кнопки есть `position: absolute`. Он нужен только для перетаскивания, поэтому в код рецепта его не включили.

<iframe title="Адаптивный тултип на основе Popover API и CSS Anchor Positioning" src="demos/adaptive-popover-and-css-anchor-positioning/" height="480"></iframe>

### Разбор решения

#### Разметка

Разметка похожа на разметку в предыдущих рецептах, но есть некоторые отличия.

Интерактивный элемент по-прежнему — кнопка. С тултипом её связывает атрибут `aria-describedby`.

Основа тултипа, как и раньше, — `<div>` с ролью `tooltip`. Новое здесь — атрибут `popover`, он переключает видимость тултипа. Значение `manual` нужно, чтобы тултип не скрывался при клике на кнопку.

Для подсказок есть и значение `hint`. Такой поповер не закрывает открытые меню и поповеры со значением `auto`. Но, как и `auto`, он закрывается при клике вне поповера, в том числе по кнопке. А поддерживают `hint` пока только Chrome и Edge со 151 версии и Firefox со 153.

В рецепте мы специально не связываем тултип с кнопкой атрибутом [`popovertarget`](/html/popover/#obyazatelnye-atributy). Он открывает поповер по [клику](/js/element-click/), а нам нужно показывать тултип при наведении курсора или [фокусе](/js/element-focus/).

Также в этом рецепте не нужен дополнительный контейнер вокруг кнопки и тултипа: «привяжем» тултип напрямую к кнопке.

```html
<button
  class="button tooltip-anchor"
  id="tooltip-anchor"
  aria-describedby="tooltip"
>
  ❤️
</button>
<div
  class="tooltip"
  id="tooltip"
  role="tooltip"
  popover="manual"
>
  <div class="tooltip-content">
    Добавить в «Избранное»
  </div>
</div>
```

#### Стили

Сперва свяжем кнопку с тултипом. Для этого дадим кнопке «якорное имя» `--button-el` в свойстве [`anchor-name`](/css/anchor-name/) и затем сошлёмся на него в свойстве [`position-anchor`](/css/position-anchor/).

```css
.tooltip-anchor {
  /* Даём якорю (кнопке) имя */
  anchor-name: --button-el;
}

.tooltip {
  /* Ссылаемся на якорь, к которому привязан тултип */
  position-anchor: --button-el;
}
```

У поповера в стилях браузера по умолчанию есть `inset: 0` и `margin: auto`, они ставят его в центр экрана. Сбросим оба свойства:

- `inset` зададим сами для каждого положения тултипа;
- `margin: auto` в Chrome до 143 версии, Firefox 147 и Safari 26.0–26.1 уводит тултип от кнопки.

```css
.tooltip {
  inset: unset;
  margin: 0;
}
```

Далее опишем доступные положения тултипа относительно кнопки:

- свойство [`position-area`](/css/position-area/) со значением `top` ставит тултип сверху, это положение по умолчанию;
- `bottom: 10px` оставляет между тултипом и кнопкой место для хвостика;
- свойство [`position-try-fallbacks`](/css/position-try-fallbacks/) перечисляет запасные положения `--bottom`, `--left` и `--right`, если сверху тултип не поместился;
- правила [`@position-try`](/css/position-try-rule/) описывают каждое запасное положение.

```css
.tooltip {
  /* Выставляем положение по умолчанию относительно якоря */
  position-area: top;
  bottom: 10px;
  /* Добавляем фолбэки, если дефолт не отработал */
  position-try-fallbacks: --bottom, --left, --right;
}

/* Описываем, что значат фолбэки */
@position-try --bottom {
  position-area: bottom;
  top: 10px;
  bottom: unset;
}

@position-try --left {
  position-area: left;
  max-width: 200px;
  right: 10px;
  bottom: unset;
}

@position-try --right {
  position-area: right;
  max-width: 200px;
  left: 10px;
  bottom: unset;
}
```

Создадим хвостики тултипа с помощью псевдоэлементов [`::after`](/css/after/) и [`::before`](/css/before/). Хвостиков будет четыре, но в каждом из возможных четырёх положений тултипа (сверху, снизу, справа, слева) увидим только один.

```css
/* Хвостики */
.tooltip::before,
.tooltip::after,
.tooltip .tooltip-content::before,
.tooltip .tooltip-content::after {
  /* Якоримся на тот же элемент, что и тултип */
  position-anchor: --button-el;
  content: '';
  position: fixed;
  background-color: inherit;
  margin: auto;
}
```

Сделаем тултип якорем. Это нужно для управления видимостью хвостиков.

```css
.tooltip {
  /* Делаем тултип якорем */
  anchor-name: --tooltip-el;
}
```

Опишем стили, которые будут управлять видимостью хвостиков. Растянем хвостики между двумя якорями `--button-el` и `--tooltip-el` с помощью функции [`anchor()`](/css/anchor-function/). Хвостик, у которого размер между якорями положительный, будет виден, остальные — нет.

Хвостики для вертикальной ориентации опишем с помощью `::after` и `::before` у элемента `.tooltip`.

```css
/* Для вертикальной ориентации */
.tooltip::before,
.tooltip::after {
  left: anchor(--button-el start);
  right: anchor(--button-el end);
  width: 10px;
  max-height: 10px;
}

/* Для случая, когда тултип под кнопкой */
.tooltip::before {
  /* Растягиваем хвостик между двумя якорями */
  top: anchor(--button-el end);
  bottom: anchor(--tooltip-el start);
  translate: 0 7px;
  rotate: 45deg;
}

/* Для случая, когда тултип над кнопкой */
.tooltip::after {
  /* Растягиваем хвостик между двумя якорями */
  top: anchor(--tooltip-el end);
  bottom: anchor(--button-el start);
  translate: 0 -7px;
  rotate: 45deg;
}
```

Хвостики для горизонтальной ориентации опишем с помощью `::after` и `::before` у элемента `.tooltip-content`.

```css
/* Для горизонтальной ориентации */
.tooltip .tooltip-content::before,
.tooltip .tooltip-content::after {
  top: anchor(--button-el start);
  bottom: anchor(--button-el end);
  height: 10px;
  max-width: 10px;
}

/* Для случая, когда тултип справа от кнопки */
.tooltip .tooltip-content::before {
  /* Растягиваем хвостик между двумя якорями */
  left: anchor(--button-el end);
  right: anchor(--tooltip-el start);
  translate: 7px;
  rotate: 45deg;
}

/* Для случая, когда тултип слева от кнопки */
.tooltip .tooltip-content::after {
  /* Растягиваем хвостик между двумя якорями */
  left: anchor(--tooltip-el end);
  right: anchor(--button-el start);
  translate: -7px;
  rotate: 45deg;
}
```

#### JavaScript

Для начала найдём все элементы, которые понадобятся нам для работы с тултипом: сам тултип и кнопку, к которой он привязан.

```javascript
const tooltip = document.querySelector('#tooltip')
const tooltipAnchor = document.querySelector('#tooltip-anchor')
```

Напишем функции для отображения и скрытия тултипа. Ранее мы это делали с помощью смены CSS-классов. Теперь используем методы поповера `showPopover()` и `hidePopover()`.

```javascript
const showTooltip = () => {
  tooltip.showPopover()
}

const hideTooltip = () => {
  tooltip.hidePopover()
}
```

Навесим на кнопку обработчики событий. Она, как и в предыдущих рецептах, умеет показывать тултип при наведении курсора или фокусе с клавиатуры. Закрываться тултип будет, когда курсор уходит с кнопки или кнопка теряет фокус, а также при нажатии на клавишу <kbd>Escape</kbd>.

```javascript
tooltipAnchor.addEventListener('mouseenter', showTooltip)
tooltipAnchor.addEventListener('focus', showTooltip)

tooltipAnchor.addEventListener('mouseleave', hideTooltip)
tooltipAnchor.addEventListener('blur', hideTooltip)

tooltipAnchor.addEventListener('keydown', (event) => {
  if (event.key === 'Escape') {
    hideTooltip()
  }
})
```

## Адаптивный без JavaScript на основе `interestfor`

<aside>

⚠️ Рецепт работает не во всех браузерах. Атрибут `interestfor` поддерживают только Chrome и Edge со 142 версии. В Firefox и Safari тултип не откроется. Для них подключите [полифил `interestfor`](https://github.com/mfreed7/interestfor) или используйте рецепт на основе Popover API и CSS Anchor Positioning.

</aside>

В предыдущем рецепте тултип показывает и скрывает JavaScript. Атрибут `interestfor` делает это сам.

### Готовое решение

Добавим кнопке атрибут `interestfor` с `id` тултипа. Тултипу поставим `popover="hint"`:

```html
<button
  class="button tooltip-anchor"
  id="tooltip-anchor"
  interestfor="tooltip"
  aria-describedby="tooltip"
>
  ❤️
</button>
<div
  class="tooltip"
  id="tooltip"
  role="tooltip"
  popover="hint"
>
  <div class="tooltip-content">
    Добавить в «Избранное»
  </div>
</div>
```

Стили возьмём из предыдущего рецепта без изменений. JavaScript не нужен.

Наведите курсор на кнопку, а потом переведите его на тултип. Тултип не закроется. Кнопку тоже можно перетаскивать.

<iframe title="Адаптивный тултип на основе interestfor" src="demos/adaptive-interestfor/" height="480"></iframe>

### Разбор решения

Атрибут `interestfor` связывает кнопку с тултипом по `id`. Браузер показывает тултип, когда пользователь:

- наводит курсор на кнопку;
- переводит на неё фокус с клавиатуры;
- долго нажимает на неё на сенсорном экране.

Тултип закрывается, когда курсор уходит и с кнопки, и с тултипа, когда кнопка теряет фокус и по нажатию <kbd>Escape</kbd>. Поэтому тултип выполняет требование 1.4.13 из [WCAG](https://www.w3.org/WAI/WCAG22/Understanding/content-on-hover-or-focus), руководства по доступности веб-контента: подсказку можно прочитать под экранной лупой.

Перед показом и скрытием браузер ждёт небольшую паузу. Её можно поменять свойством `interest-delay`:

```css
.tooltip-anchor {
  interest-delay: 0.2s;
}
```

Полифил не понимает это свойство. Если подключили полифил, продублируйте значение в пользовательском свойстве:

```css
.tooltip-anchor {
  interest-delay: 0.2s;
  --interest-delay: 0.2s;
}
```

Привязка к кнопке и хвостики работают так же, как в предыдущем рецепте.

## Адаптивный на основе anchored-запросов

<aside>

⚠️ Рецепт работает не во всех браузерах. Anchored-запросы поддерживают только Chrome и Edge со 143 версии. В остальных браузерах тултип будет работать, но без хвостика.

</aside>

В рецепте на основе CSS Anchor Positioning у тултипа четыре хвостика, и лишние схлопываются между якорями. С anchored-запросами хватит одного хвостика. Браузер сообщает, какое запасное положение он выбрал, и хвостик переезжает на нужную сторону.

### Готовое решение

Разметка и JavaScript те же, что в рецепте на основе CSS Anchor Positioning. Обёртка `.tooltip-content` больше не нужна:

```html
<button
  class="button tooltip-anchor"
  id="tooltip-anchor"
  aria-describedby="tooltip"
>
  ❤️
</button>
<div
  class="tooltip"
  id="tooltip"
  role="tooltip"
  popover="manual"
>
  Добавить в «Избранное»
</div>
```

В стилях тултипа заменим `anchor-name` на `container-type: anchored`. Положения тултипа в `@position-try` не меняются. Четыре хвостика заменим одним:

```css
.tooltip {
  container-type: anchored;
}

.tooltip::before {
  position: fixed;
  position-anchor: --button-el;
  position-area: top;
  bottom: 7px;
  width: 10px;
  height: 10px;
  background-color: inherit;
  rotate: 45deg;
}

@supports (container-type: anchored) {
  .tooltip::before {
    content: '';
  }
}

@container anchored(fallback: --bottom) {
  .tooltip::before {
    position-area: bottom;
    top: 7px;
    bottom: auto;
  }
}

@container anchored(fallback: --left) {
  .tooltip::before {
    position-area: left;
    right: 7px;
    bottom: auto;
  }
}

@container anchored(fallback: --right) {
  .tooltip::before {
    position-area: right;
    left: 7px;
    bottom: auto;
  }
}
```

Перетащите кнопку к разным краям вьюпорта. Хвостик всегда смотрит на кнопку.

<iframe title="Адаптивный тултип на основе anchored-запросов" src="demos/adaptive-anchored-container-queries/" height="480"></iframe>

### Разбор решения

Свойство `container-type: anchored` делает тултип контейнером для контейнерных запросов. Такой контейнер знает, какое запасное положение из `position-try-fallbacks` выбрал браузер.

Хвостик — псевдоэлемент `::before`. Он привязан к той же кнопке, что и тултип, и тоже встаёт на место с помощью `position-area`. По умолчанию хвостик над кнопкой, как и тултип. `bottom: 7px` оставляет между хвостиком и кнопкой 7 пикселей. Большая часть хвостика ложится на тултип, снаружи видно только уголок.

```css
.tooltip::before {
  position: fixed;
  position-anchor: --button-el;
  position-area: top;
  bottom: 7px;
}
```

Запрос `@container anchored(fallback: --bottom)` срабатывает, когда браузер выбрал положение `--bottom`. Тогда хвостик переезжает под кнопку. Так же устроены запросы для `--left` и `--right`.

```css
@container anchored(fallback: --bottom) {
  .tooltip::before {
    position-area: bottom;
    top: 7px;
    bottom: auto;
  }
}
```

Контейнерный запрос меняет стили только потомков контейнера. А псевдоэлементы `::before` и `::after` проверяют сам элемент, к которому относятся. Поэтому хвостик можно сделать без лишней разметки.

Браузер без поддержки anchored-запросов оставит хвостик над кнопкой, даже если тултип окажется снизу. Поэтому `content` задаём только внутри [`@supports`](/css/supports/). Без `content` псевдоэлемент не появится, и тултип останется без хвостика.

```css
@supports (container-type: anchored) {
  .tooltip::before {
    content: '';
  }
}
```

## Выводы

В зависимости от требований можно использовать как статичный, так и адаптивный тултипы.

Если интерфейс без скролла, а элемент далеко от краёв экрана, то можно использовать статичный.

В остальных случаях лучше подойдёт адаптивный.

Во всех современных браузерах адаптивность можно реализовать с помощью CSS Anchor Positioning. Intersection Observer пригодится, если нужно поддержать старые версии браузеров.

В Chrome и Edge тултип можно собрать без JavaScript на основе `interestfor`, а хвостик упростить с помощью anchored-запросов. В Firefox и Safari этих возможностей пока нет.
