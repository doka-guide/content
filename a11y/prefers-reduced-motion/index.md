---
title: "`prefers-reduced-motion`"
description: "Как управлять анимацией на сайте и сделать её доступной."
baseline:
  - group: prefers-reduced-motion
    features:
      - css.at-rules.media.prefers-reduced-motion
authors:
  - katkopikat
contributors:
  - skorobaeus
keywords:
  - ＠-правило
  - media
  - media-query
  - управление анимацией
related:
  - css/media
  - css/animation
  - a11y/chto-takoe-a11y
tags:
  - doka
---

## Кратко

Одно из значений директивы [@media](/css/media/) для проверки пользовательских настроек воспроизведения анимации.

Большинство современных операционных систем позволяют пользователю настраивать параметры анимации в настройках. Медиа-запрос `prefers-reduced-motion` позволяет определить, отключена или уменьшена анимация в системе, и применять стили CSS, которые это учитывают.

С помощью `prefers-reduced-motion` можно замедлить или полностью отключить анимацию.

## Как пишется

У `prefers-reduced-motion` есть два значения:

- `no-preference` — настройки анимации по умолчанию;
- `reduce` — пользователь просит уменьшить движение в интерфейсе.

В примере добавляем плавную прокрутку только для пользователей, у которых не отключена анимация на уровне системы.

```css
@media (prefers-reduced-motion: no-preference) {
  html {
    scroll-behavior: smooth;
  }
}
```

## Зачем?

Пользователь может отключить анимацию по разным причинам, например:

- не все люди воспринимают анимацию одинаково. То, что может показаться плавным и приятным глазу одним, раздражает или отвлекает других (мигающая реклама, сложные параллаксы, автоматическое воспроизведение видео);
- медицинские аспекты: у некоторых людей могут быть [вестибулярные расстройства](https://www.a11yproject.com/posts/understanding-vestibular-disorders/), при которых даже простая анимация вызывает головокружение или тошноту;
- сайты с большим количеством анимации могут быстро снижать заряд батареи мобильных устройств или использовать больше трафика. Например, для автоматического воспроизведения видео потребуется больше данных, чем для показа статического изображения.

## Примеры использования

### Отключаем или замедляем анимацию

Допустим, у кнопки есть весёлая анимация — кнопка трясётся:

```css
.button {
  animation: shake 300ms linear infinite both;
}
```

Если пользователь попросил уменьшить анимацию, её можно полностью отключить:

```css
@media (prefers-reduced-motion: reduce) {
  .button {
    animation: none;
  }
}
```

Или замедлить в два раза:

```css
@media (prefers-reduced-motion: reduce) {
  .button {
    animation: shake 600ms linear infinite both;
  }
}
```

И, наоборот, можем проигрывать анимацию только если у пользователя нет предпочтений в показе анимации:

```css
@media (prefers-reduced-motion: no-preference) {
  .button {
    animation: shake 300ms linear infinite both;
  }
}
```

У такой записи два преимущества:

- меньше кода;
- старые браузеры, которые не поддерживают `prefers-reduced-motion`, просто проигнорируют это правило и отобразят только оригинальный элемент без анимации.

### Плавная прокрутка

```css
html {
  scroll-behavior: smooth;
}
```

Если установить [`scroll-behavior: smooth`](/css/scroll-behavior/) на [`<html>`](/html/html/), то, когда пользователь нажмёт на [якорную ссылку](/html/a/), страница плавно прокрутится до нужной позиции.

К сожалению, в CSS пока нет никакого контроля над скоростью прокрутки страницы. Если страница длинная, то прокрутка может быть очень быстрой. Людям, чувствительным к резкой анимации, это может быть неприятно.

Можно обернуть `scroll-behavior` в медиа-запрос, чтобы отключить плавную прокрутку и просто открыть страницу в нужном месте, если пользователь изменил настройки анимации:

```css
@media (prefers-reduced-motion: no-preference) {
  html {
    scroll-behavior: smooth;
  }
}
```

#### А что с JavaScript?

Узнать предпочтения по анимации в JavaScript можно через [`matchMedia`](/js/match-media/). Так выглядит эта же настройка поведения прокрутки в JavaScript:

```javascript
const prefersReducedMotion = window.matchMedia(
  '(prefers-reduced-motion: reduce)')
const button = document.querySelector('.to-top')

button.addEventListener('click', () => {
  const behavior = prefersReducedMotion.matches
    ? 'instant'
    : 'smooth'

  window.scrollTo({
    top: 0,
    left: 0,
    behavior
  })
})
```

### Оптимизация загрузки стилей и библиотек

Если у вас много CSS, связанного с анимацией, можно вынести стили для её воспроизведения в отдельный файл и подключить его с медиа-запросом. Если пользователь отказался от анимации, браузер не применит эти стили. Файл он всё равно скачает, но с низким приоритетом и не блокируя отрисовку страницы:

```html
<link
  rel="stylesheet"
  href="animations.css"
  media="(prefers-reduced-motion: no-preference)"
>
```

Тяжёлые библиотеки для анимаций можно вообще не загружать. В примере ниже, если пользователь предпочитает уменьшить количество анимации, то функция сделает `return` и её выполнение прервётся. Благодаря этому не произойдёт импорт [GreenSock](https://greensock.com/) (GSAP).

```javascript
const prefersReducedMotion = window.matchMedia(
  '(prefers-reduced-motion: reduce)')

const loadGSAPAndInitAnimations = () => {
  if (prefersReducedMotion.matches) return

  import('gsap').then((object) => {
    const gsap = object.default
    // Здесь инициализируем анимацию с использованием GSAP
  })
}

loadGSAPAndInitAnimations()
```

<aside>

☝️ Обратите внимание, что корректный синтаксис включает круглые скобки:

```javascript
window.matchMedia('(prefers-reduced-motion: reduce)')

// Так работать не будет!
window.matchMedia('prefers-reduced-motion: reduce')
```

</aside>

## Поддержка

Имеет [отличную поддержку](https://caniuse.com/prefers-reduced-motion) всеми современными браузерами.

## Системные настройки

В разных операционных системах настройки могут располагаться в разных местах, но искать их нужно в разделах, которые связаны с доступностью и специальными возможностями. В некоторых системах движение можно уменьшить, в других отключить анимацию полностью. Например, как в Windows 10.

<details>
  <summary>Windows 10</summary>

  Параметры > Специальные возможности > Дисплей > Показывать анимацию в Windows.

  Ещё вариант: нажмите <kbd>Win</kbd> + <kbd>R</kbd>, введите `sysdm.cpl` и откройте «Дополнительно > Быстродействие > Параметры > Визуальные эффекты». Снимите флажок «Анимированные элементы управления и элементы внутри окна».

</details>

<details>
  <summary>Windows 11</summary>

  Параметры > Специальные возможности > Визуальные эффекты > Эффекты анимации.

  Ещё вариант: нажмите <kbd>Win</kbd> + <kbd>R</kbd>, введите `sysdm.cpl` и откройте «Дополнительно > Быстродействие > Параметры > Визуальные эффекты». Снимите флажок «Анимированные элементы управления и элементы внутри окна».

</details>

<details>
  <summary>macOS</summary>

  Системные настройки > Универсальный доступ > Движение > Уменьшить движение.

  До macOS 26: Системные настройки > Универсальный доступ > Дисплей > Уменьшить движение.

</details>

<details>
  <summary>iOS</summary>

  Настройки > Универсальный доступ > Движение > Уменьшение движения.

</details>

<details>
  <summary>Android</summary>

  Настройки > Специальные возможности > Цвет и движение > Убрать анимации.

</details>

## Тестирование и эмуляция

Если хотите посмотреть, как работает `prefers-reduced-motion`, но не хочется лезть в настройки системы, в браузерах на Chromium можно эмулировать её включение.

### Chrome

1. Откройте средства разработчика (<kbd>F12</kbd>).
1. Зайдите в «Другие инструменты» (More tools).
1. Выберите вкладку «Отрисовка» (Rendering).
1. Включите «Эмулировать медиафункцию CSS prefers-reduced-motion» (Emulate CSS media feature prefers-reduced-motion).

### Edge

1. Откройте средства разработчика (<kbd>F12</kbd>) и нажмите <kbd>Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>P</kbd> в Windows/Linux или <kbd>Cmd</kbd> + <kbd>Shift</kbd> + <kbd>P</kbd> в macOS — откроется меню команд.
1. Начните вводить _reduced_ и выберите «Эмулировать CSS prefers-reduced-motion», после чего нажмите <kbd>Enter</kbd>.

Посмотрите, проигрывается ли анимация ниже. При активном режиме котик должен быть статичным.

<iframe title="Отключаем анимацию" src="demos/disable-animation/" height="290"></iframe>

```html
<picture>
  <!-- Анимированный котик -->
  <source
    srcset="nyancat.gif"
    type="image/gif"
    media="(prefers-reduced-motion: no-preference)"
  >

  <!-- Статичный котик -->
  <img
    src="nyancat.png"
    alt="Котик с телом из печенья летит в космосе
      и оставляет за собой шлейф из радуги"
  >
</picture>
```

## Ссылки

- [MDN](https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion).
- [prefers-reduced-motion: Sometimes less movement is more](https://web.dev/prefers-reduced-motion/).
- [Respecting Users’ Motion Preferences](https://www.smashingmagazine.com/2021/10/respecting-users-motion-preferences/).
