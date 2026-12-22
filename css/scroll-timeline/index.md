---
title: "`scroll-timeline`"
description: "Создаёт шкалу прокрутки: анимация на ней идёт не по времени, а вслед за прокруткой контейнера"
baseline:
  - group: scroll-driven-animations
    features:
      - css.properties.scroll-timeline
      - css.properties.scroll-timeline-axis
      - css.properties.scroll-timeline-axis.block
      - css.properties.scroll-timeline-axis.inline
      - css.properties.scroll-timeline-axis.x
      - css.properties.scroll-timeline-axis.y
      - css.properties.scroll-timeline-name
authors:
  - drakesbot12
contributors:
  - solarrust
keywords:
  - scroll timeline
  - scroll-driven animation
  - CSS scroll animation
  - animation timeline
related:
  - css/animation
  - css/keyframes
tags:
  - doka
---

## Кратко

`scroll-timeline` создаёт на элементе именованную шкалу прокрутки. Анимация на такой шкале идёт не по времени, а вслед за прокруткой элемента.

Это шорткат для `scroll-timeline-name` и `scroll-timeline-axis`.

## Пример

Создадим прокручиваемый контейнер и прогресс-бар, который заполняется по мере прокрутки.

```html
<div class="container">
  <div class="progress"></div>
  <div class="content">
    <h1>Большая статья</h1>

    <p>...</p>
    <p>...</p>
    <p>...</p>

    <p>Вы дочитали статью до конца!</p>
  </div>
</div>
```

```css
.container {
  position: relative;
  width: 320px;
  height: 350px;

  overflow-y: auto;

  border-radius: 16px;
  border: 1px solid #2E9AFF;
  background: rgb(255 255 255 / 0.05);

  scroll-timeline: --scroll-block y;
}

.progress {
  position: sticky;
  top: 0;

  height: 5px;
  width: 100%;
  background: #2E9AFF;

  transform-origin: left;
  transform: scaleX(0);

  animation: fill 1ms linear both;
  animation-timeline: --scroll-block;
}

@keyframes fill {
  from { transform: scaleX(0); }
  to { transform: scaleX(1); }
}
```

<iframe title="Анимация, зависящая от прокрутки" src="demos/basic/" height="500"></iframe>

## Как понять

Обычная анимация идёт по времени, а анимация на шкале прокрутки — вслед за прокруткой.

Для работы нужны два элемента:
1. прокручиваемый контейнер — источник шкалы;
1. элемент с анимацией, который берёт эту шкалу.

Сначала создайте на контейнере именованную шкалу прокрутки:

```css
.container {
  scroll-timeline: --article-scroll y;
}
```

Затем привяжите к ней анимацию:

```css
.progress {
  animation-timeline: --article-scroll;
}
```

Получается такая связь:

```
Прокручиваемый контейнер
→ scroll-timeline
→ animation-timeline
→ анимация
```

Браузер переводит позицию прокрутки контейнера в прогресс анимации в процентах: в самом верху 0%, в самом низу 100%. Неважно, кто прокрутил контейнер — пользователь или JavaScript.

## Как пишется

```css
scroll-timeline: <name> <axis>;
```

- `<name>` — имя шкалы, всегда начинается с `--`. Это значение свойства `scroll-timeline-name`.
- `<axis>` — ось прокрутки, которая управляет прогрессом. Это значение свойства `scroll-timeline-axis`.

Ось можно не указывать, тогда она будет `block`. Через запятую можно задать несколько шкал:

```css
.container {
  scroll-timeline: --vertical y, --horizontal x;
}
```

Типы осей прокрутки:
- `block` — прокрутка по блочной оси, значение по умолчанию. При обычном горизонтальном письме это вертикальная прокрутка.
- `inline` — прокрутка по строчной оси. При горизонтальном письме это горизонтальная прокрутка.
- `y` — всегда вертикальная прокрутка.
- `x` — всегда горизонтальная прокрутка.

`block` и `inline` зависят от направления письма. Если задать контейнеру вертикальное письмо через [`writing-mode`](/css/writing-mode/), `block` станет горизонтальной прокруткой.

Значение `none` у `scroll-timeline-name` значит, что у элемента нет именованной шкалы. Это значение по умолчанию.

Чтобы `scroll-timeline` заработал:
- элемент должен быть контейнером прокрутки: [`overflow`](/css/overflow/) со значением `auto`, `scroll` или `hidden`;
- внутри должен быть контент больше контейнера;
- шкала должна быть привязана к анимации через [`animation-timeline`](/css/animation-timeline/).

## Подсказки

💡 Если контент помещается в контейнер, шкала неактивна: анимация не применяется, и элемент остаётся в обычных стилях.

💡 С `overflow: hidden` полос прокрутки нет, но контейнер всё равно прокручивается из JavaScript, по <kbd>Tab</kbd> и по якорю. Прогресс анимации при этом меняется. С `overflow: clip` элемент не становится контейнером прокрутки, и шкала неактивна.

💡 Пишите `animation-timeline` после шортката [`animation`](/css/animation/). Шорткат сбрасывает `animation-timeline` к значению `auto`, и анимация снова пойдёт по времени. Ошибки в консоли не будет, анимация просто перестанет зависеть от прокрутки.

💡 Время на шкале прокрутки не идёт, поэтому длительность анимации растягивается на весь путь прокрутки. `1ms` в примере — просто ненулевая длительность, которую раньше требовал Firefox. Браузеры с поддержкой `scroll-timeline` понимают и `animation-duration: auto`.

💡 Если анимацией управляет прокрутка ближайшего прокручиваемого предка, имя можно не придумывать. Анонимная шкала `animation-timeline: scroll()` даст тот же результат. Имя нужно, когда шкалу надо взять у конкретного контейнера.

💡 Есть похожее свойство [`view-timeline`](/css/view-timeline/). Оно привязывает анимацию не к прокрутке контейнера, а к тому, как сам элемент появляется в области видимости. Подробнее — в разделе [«Анимации по скроллу»](/css/animation/#animacii-po-skrollu) статьи про `animation`.

💡 Иногда анимация идёт по шкале `view()`, а начать или закончить её нужно на краю прокрутки. Для этого с Chrome 147 у свойства `animation-range` есть диапазон `scroll`: `scroll 0%` — начало прокрутки контейнера, `scroll 100%` — конец. Здесь анимация идёт от начала прокрутки до `entry 0%` — момента, когда элемент начинает появляться во вьюпорте:

```css
.indicator {
  animation-timeline: view();
  animation-range: scroll 0% entry 0%;
}
```

Пока диапазон `scroll` есть только в Chrome и Edge.
