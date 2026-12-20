---
title: "`.innerHTML`"
description: "Читаем и изменяем содержание HTML-элемента."
baseline:
  - group: dom
    features:
      - api.Element.innerHTML
authors:
  - windrushfarer
contributors:
  - solarrust
related:
  - tools/web-security
  - js/dom
  - js/element
tags:
  - doka
---

## Кратко

Свойство `innerHTML` позволяет считать содержимое элемента в виде HTML-строки или установить новый HTML.

Новое значение HTML необходимо передавать в виде строки, и оно заменит текущее содержимое элемента. При передаче невалидной HTML-строки будет выброшена [ошибка](/js/errors/). HTML-строкой является строка, которая содержит валидную HTML-разметку. В `innerHTML` нельзя передать DOM-элемент.

## Пример

```html
<form>
  <label>Логин</label>
  <input type="text" id="login">
  <div class="error">Введите логин</div>
</form>
```

```js
const form = document.querySelector('form')

console.log(form.innerHTML)
// '<label>Логин</label>
// <input type="text" id="login">
// <div class="error">Введите логин</div>'

// Меняем содержимое новым HTML
form.innerHTML = '<div class="success">Вход выполнен</div>'
```

HTML после изменения:

```html
<form>
  <div class="success">Вход выполнен</div>
</form>
```

<iframe title="Пример работы свойства" src="demos/index/" height="650"></iframe>

## Как понять

Браузер предоставляет разработчику возможность управлять содержимым на странице и менять его как угодно. `innerHTML` — самый простой способ считать или изменить HTML-содержимое элемента. Это свойство использует строки, что даёт возможность легко менять и очищать содержимое элементов.

Когда в `innerHTML` присваивается новое значение, всё предыдущее содержимое удаляется и создаётся новое, что приводит к [перерисовке страницы](/tools/how-the-browser-creates-pages/).

## Как пишется

Обращение к свойству `innerHTML` вернёт содержимое элемента в виде HTML-строки. Просмотреть или изменить содержимое можно у всех элементов, включая [`<html>`](/html/html/) и [`<body>`](/html/body/). Присвоение нового значения к свойству очистит всё текущее содержимое и заменит его новым HTML.

```js
document.body.innerHTML = '<h1>Hello Inner HTML!<h1>'
```

В результате в документ будет вставлен HTML:

```html
<h1>Hello Inner HTML!</h1>
```

<aside>

☝️ Стоит помнить, что строка с HTML-разметкой — это не DOM-элемент. `innerHTML` работает только со строкой, самостоятельно разбирает её содержимое и создаёт элементы.

</aside>

```js
// Здесь создаётся полноценный DOM-элемент
const divEl = document.createElement('div')

document.body.innerHTML = divEl
```

Так как в `divEl` находится объект DOM-элемента, то при присвоении в `innerHTML` он приведётся к строке, в результате в элемент вставится строка `"[object HTMLDivElement]"`.

```html
<body>[object HTMLDivElement]<body>
```

Если передать в `innerHTML` строку с невалидным HTML, то будет выброшена ошибка. Однако большинство современных браузеров помогают разработчику. Они умеют самостоятельно дополнять разметку (например, если забыли закрыть тег) и даже дают возможность использовать кастомные теги. Поэтому встретить ошибку при передаче в `innerHTML` невалидного HTML очень сложно.

Несмотря на то, что с помощью `innerHTML` можно вставить любой HTML, существуют некоторые ограничения, связанные с [безопасностью веб-приложений](/tools/web-security/).

Если передать в `innerHTML` строку с тегом [`<script>`](/html/script/), то элемент успешно вставится в страницу, но скрипт, который содержится внутри, не исполнится. Но исполнить вредоносный код возможно и без тега `<script>`. Поэтому **не рекомендуется** вставлять с помощью `innerHTML` любой HTML из ненадёжных источников, например, полученный с неизвестного сервера.

Также не рекомендуется использовать `innerHTML`, если нужно просто изменить текст в элементе. Для этой задачи есть свойство [`innerText`](/js/element-innertext/) или [`textContent`](/js/element-textcontent/).

```js
// Скрипт станет частью body, но не выполнится
document.body.innerHTML =
'<script>alert("Мы не смогли вас взломать :(")</script>'

// После вставки в HTML, картинка не загрузится,
// и тогда сработает код из onerror
document.body.innerHTML =
'<img src="broken-link" ' +
'onerror="alert(\'Теперь вы точно взломаны!\')">'
```

### `setHTML()` вместо `innerHTML`

Если HTML всё-таки пришёл из ненадёжного источника, вставляйте его методом `setHTML()`. Он разбирает строку так же, как `innerHTML`, но перед вставкой вычищает опасное: теги `<script>`, [`<iframe>`](/html/iframe/), [`<object>`](/html/object/), [`<embed>`](/html/embed/), обработчики событий вроде `onerror` и ссылки с `javascript:`.

```js
const comment = '<b onclick="alert(1)">Привет!</b>'

document.body.setHTML(comment)
```

В `<body>` окажется `<b>Привет!</b>`: обработчик `onclick` метод удалил. Что именно оставить, можно настроить вторым аргументом — объектом с полем `sanitizer`:

```js
const sanitizer = new Sanitizer({ elements: ['p', 'b'] })

element.setHTML(html, { sanitizer })
```

`setHTML()` работает в Chrome и Edge с версии 146 и в Firefox с версии 148. В Safari метода пока нет.

У метода есть пара — `setHTMLUnsafe()`. Он ничего не вычищает сам, если не передать ему в настройках объект `Sanitizer`. Используйте его только для разметки, которой доверяете.
