---
title: "`:scope`"
description: "Ссылаемся на элемент, от которого идёт поиск: в querySelectorAll() и внутри @scope."
baseline:
  - group: scope-pseudo
    features:
      - css.selectors.scope
      - css.selectors.scope.dom_api
authors:
  - drakesbot12
keywords:
  - scope
  - область видимости селекторов
  - querySelector
related:
  - css/scope
  - js/query-selector
  - css/has
tags:
  - doka
---

## Кратко

`:scope` соответствует элементу, от которого идёт поиск.

- В JavaScript при вызове [`querySelector()`](/js/query-selector/) и [`querySelectorAll()`](/js/query-selector-all/) `:scope` — это сам элемент, на котором вызвали метод. Например, `list.querySelectorAll(':scope > li')` выберет только прямых детей `list`.
- В CSS внутри [`@scope`](/css/scope/) `:scope` — корень области. В `@scope (.card)` это сам элемент `.card`.

## Пример

Выделим только прямых детей списка, без вложенных пунктов:

```js
const list = document.querySelector('.list')
const directChildren = list.querySelectorAll(':scope > li')
directChildren.forEach((li) => li.classList.add('highlight'))
```

<iframe title=":scope — подсветка прямых детей списка" src="demos/basic/" height="580"></iframe>

## Как пишется

`:scope` пишут в селекторе, как любой другой псевдокласс. Внутри `@scope` он выбирает корень области:

```css
@scope (.card) {
  :scope {
    outline: 2px dashed #2E9AFF;
  }

  :scope > h2 {
    color: #2E9AFF;
  }
}
```

В JavaScript `:scope` ставят слева от комбинатора:

```js
// Прямые дочерние <li>
list.querySelectorAll(':scope > li')

// Прямые дочерние <li>, кроме первого
list.querySelectorAll(':scope > li + li')
```

## Как понять

Селектор `> li` в `querySelectorAll()` написать нельзя: слева от `>` нужен элемент, от которого вести отсчёт. `:scope` и есть этот элемент — тот, на котором вызвали метод. Поэтому `list.querySelectorAll(':scope > li')` выберет только прямых детей `list`, а не всех потомков.

Без `:scope` есть ловушка. Метод возвращает только потомков элемента, но селектор браузер сверяет со всем документом. Предок из селектора может оказаться снаружи:

```html
<div>
  <ul class="list">
    <li>Пункт</li>
  </ul>
</div>
```

```js
const list = document.querySelector('.list')

list.querySelectorAll('div li').length
// 1: div снаружи списка, но подходит

list.querySelectorAll(':scope div li').length
// 0: div ищут только внутри списка
```

Соседей элемента `querySelectorAll()` не находит. Селекторы `:scope + .item` и `:scope ~ .item` всегда вернут пустой список: соседи не бывают потомками.

Внутри `@scope` селектор и так ищет элементы только в области, но сам корень не выбирает. Для корня нужен `:scope`. Комбинатор там можно писать и без него: `> h2` выберет те же заголовки, что `:scope > h2`, но с меньшей специфичностью.

## Подсказки

💡 `:scope` повышает [специфичность](/css/specificity/) селектора так же, как класс.

💡 В стилях документа без `@scope` `:scope` совпадает с корнем документа, как [`:root`](/css/root/). Поэтому в обычных стилях его почти не пишут.
