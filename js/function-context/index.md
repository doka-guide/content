---
title: "В поисках `this`"
description: "Чтобы узнать, чему равен `this`, проверьте, какая функция и как вызывается"
authors:
  - bespoyasov
  - gvozdenkov
editors:
  - tachisis
contributors:
  - lira-bazh
keywords:
  - use strict
  - строгий режим
  - bind
  - call
  - apply
  - constructor конструктор
  - стрелочная функция
  - arrow function
  - new
related:
  - tools/programming-paradigms
  - tools/bundlers
  - js/language-versions
tags:
  - article
---

## Кратко

`this` — ключевое слово. Его значение зависит от того, какая это функция и как её вызвали:

```js
'use strict'

function whoAmI() {
  console.log(this)
}

const user = { name: 'User', whoAmI }

user.whoAmI() // объект user
whoAmI() // undefined
```

Можно думать о `this` как о скрытом параметре обычной функции: его значение задаётся в момент вызова. У стрелочных функций своего `this` нет, они берут его из окружения, где их создали.

## Алгоритм нахождения `this`

<aside>

☝️ Все примеры ниже — для [строгого режима](/js/use-strict/). В нестрогом режиме значение `this` местами будет отличаться. В модулях строгий режим включён автоматически.

</aside>

### `this` в глобальном окружении

Самый простой случай — `this` вне функции, на верхнем уровне кода:

```js
'use strict'

console.log('This is:', this)
```

![Блок-схема: если код запущен как модуль, this равен undefined. Если нет, а среда выполнения не меняет this, он равен глобальному объекту, в браузере это window. Если меняет, this равен значению от среды, в Node.js это module.exports](images/global-this.png)

В этом случае алгоритм нахождения `this` такой. Код запускается в режиме `script` или `module`?

- если `module`, то `this` равен `undefined`;
- если `script`, `this` ссылается на глобальный объект, но среда выполнения может это изменить:
  - в браузере `this` ссылается на глобальный объект `window`;
  - в Node.js модуль CommonJS выполняется внутри функции-обёртки, поэтому `this` ссылается на `module.exports`. Пока модуль ничего не экспортировал, это пустой объект `{}`.

<aside>

☝️ На практике этот случай почти не встречается, но о нём спрашивают на собеседованиях.

</aside>

### `this` в стрелочных функциях

Если `this` внутри [стрелочной функции](/js/arrow-function/), смотрим, где эта функция определена. Поднимаемся в это окружение и начинаем алгоритм заново:

![Блок-схема: если this вне функции, это глобальное окружение. Если внутри обычной функции, идём по алгоритму для обычных функций. Если внутри стрелочной, переходим в окружение, где она определена, и начинаем заново](images/arrow-this.png)

```js
'use strict'

function logThis() {
  var arrowFunc = () => console.log('this is:', this)
  arrowFunc()
}

logThis() // this is: ?
```

Здесь `this` внутри стрелочной функции `arrowFunc`. Она определена внутри `logThis`, а это обычная функция. Значит, ищем `this` для `logThis`.

### `this` в обычной функции

Теперь нас интересует, как вызывается [обычная](/js/function/) функция `logThis`. Проверяем по порядку:

1. Вызов с оператором `new`.
1. Привязку через `bind()`.
1. Вызов через `call()` или `apply()`.
1. Вызов через точку.

Первое совпадение и определяет `this`. Если ничего не совпало, `this` равен `undefined`.

#### `this` и `new`

Если функцию вызывают с оператором `new`, `this` ссылается на новый объект. Его прототип — `logThis.prototype`, поэтому консоль покажет `logThis {}`. Это верно и для функции, которую вернул `bind()`: `new` важнее привязки.

```js
'use strict'

function logThis() {
  var arrowFunc = () => console.log('this is:', this)
  arrowFunc()
}

new logThis() // this is: logThis {}

// И даже так, без скобочек.
// `new` всё равно вызывает функцию
new logThis // this is: logThis {}

logThis() // this is: ?
```

#### `this` и `bind()`

Метод [`bind(thisArg, ...args)`](/js/bind-call-apply/#bind) не вызывает функцию, а возвращает новую. У новой функции:

- `this` закреплён за значением `thisArg`;
- первые аргументы заранее равны `...args`;
- `call()`, `apply()` и повторный `bind()` уже не меняют `this`. Изменить его может только `new`.

```js
'use strict'

function logThis() {
  var arrowFunc = () => console.log('this is:', this)
  arrowFunc()
}

var thisArgUser = { name: 'User' }
var thisArgAdmin = { name: 'Admin' }

var logBind = logThis.bind(thisArgUser)
logBind() // this is: { name: 'User' }

// this уже закреплён первым bind, задать его другим нельзя
logBind.call(thisArgAdmin) // this is: { name: 'User' }
logBind.apply(thisArgAdmin) // this is: { name: 'User' }

var secondLogBind = logBind.bind(thisArgAdmin)
secondLogBind() // this is: { name: 'User' }
```

`bind()` запоминает ссылку на объект, а не его копию. Если поменять поля объекта, `this` увидит изменения. Если связать переменную с новым значением, `this` не изменится. Подробнее о ссылках — в статье [«Хранение по ссылке и по значению»](/js/ref-type-vs-value-type/).

```js
'use strict'

function logThis() {
  var arrowFunc = () => console.log('this is:', this)
  arrowFunc()
}

var thisArgUser = { name: 'User' }

var logBind = logThis.bind(thisArgUser)
logBind() // this is: { name: 'User' }

// Поменяли поле объекта, на который ссылается this
thisArgUser.name = 'SuperUser'
logBind() // this is: { name: 'SuperUser' }

// Связали переменную с новым значением.
// this по-прежнему ссылается на старый объект
thisArgUser = 42
logBind() // this is: { name: 'SuperUser' }
```

Ещё один хитрый пример на понимание `bind()` и `new`:

```js
function Point(x, y) {
  this.x = x
  this.y = y
  console.log(this)
}

const superThis = { z: 3 }
const YAxisPoint = Point.bind(superThis, 1)

const a = new YAxisPoint(2) // Point { x: 1, y: 2 }
```

Идём по алгоритму:

1. `this` внутри функции? Да, внутри `Point`.
1. Это обычная функция? Да, не стрелочная.
1. Функция вызывается с `new`? Да: `YAxisPoint` — это `Point` после `bind()`, и её вызывают с `new`.
1. Значит, `this` ссылается на новый объект с прототипом `Point.prototype`. Привязка к `superThis` не действует, а аргумент `1` из `bind()` сохраняется: функция `Point` вызывается как `Point(1, 2)`. Присвоения `this.x` и `this.y` дают объект `Point { x: 1, y: 2 }`.

#### `this` и `call()`, `apply()`

Если функцию вызывают через [`call(thisArg, ...args)`](/js/bind-call-apply/#call) или [`apply(thisArg, argsArray)`](/js/bind-call-apply/#apply), `this` ссылается на значение `thisArg`.

```js
'use strict'

function logThis() {
  var arrowFunc = () => console.log('this is:', this)
  arrowFunc()
}

var thisArg = { name: 'User' }
logThis.call(thisArg) // this is: { name: 'User' }
logThis.apply(thisArg) // this is: { name: 'User' }

thisArg = 42
logThis.call(thisArg) // this is: 42
logThis.apply(thisArg) // this is: 42

logThis() // this is: ?
```

Если функция вызывается без `call()` или `apply()`, идём дальше по алгоритму.

#### `this` при вызове через точку

Если функцию вызывают как метод, через точку, `this` ссылается на объект слева от точки. В `obj.logThis()` это `obj`. С квадратными скобками так же: в `obj['logThis']()` `this` тоже равен `obj`.

Иначе `this` равен `undefined`.

```js
'use strict'

function logThis() {
  var arrowFunc = () => console.log('this is:', this)
  arrowFunc()
}

var obj = {
  name: 'User',
  logThis,
}

obj.logThis()
// this is: { name: 'User', logThis: [Function: logThis] }

logThis() // this is: ?
```

Чтобы лучше прочувствовать разницу, вот немного другой пример:

```js
'use strict'

function logThis() {
  var arrowFunc = () => console.log('this is:', this)
  arrowFunc()
}

var obj = {
  name: 'User',
  logThis,
}

// Сохранили функцию в переменную `log`, но не вызвали её
var log = obj.logThis
log() // this is: undefined

// Ура, наконец-то!
logThis() // this is: undefined
```

Функцию нужно именно **вызвать** через точку. Строка `var log = obj.logThis` только сохраняет функцию в переменную. Потом `log()` вызывает её без точки, без `call()`, `apply()`, `bind()` и `new`. Поэтому `this` равен `undefined`.

Теперь `this` почти всегда легко найти. Осталось одно исключение — внешние API.

## Внешние API

Внешнее API может как угодно менять `this` в функции, которая передана в него как [колбэк](/js/async-in-js/#kolbeki). Но:

1. Только если это обычная (не стрелочная) функция.
1. `this` не установлен принудительно через `bind()`.

Чтобы точно узнать, чему равен `this` в случае вызова внешнего API, нужно посмотреть документацию этого API.

Пара популярных примеров внешнего API:

### `addEventListener()`

Метод описан в стандарте DOM. Он вызывает обработчик с `this`, равным элементу, на котором висит [слушатель события](/js/element-addeventlistener/).

```js
'use strict'

function handleClick() {
  console.log('this is:', this)
}

// this будет ссылаться на body — элемент,
// на котором висит слушатель
document.body.addEventListener('click', handleClick)

// this будет { value: 42 },
// потому что мы явно задали его через bind
document.body.addEventListener(
  'click',
  handleClick.bind({ value: 42 })
)
```

### `setTimeout()`

Поведение [`setTimeout()`](/js/settimeout/) зависит от среды. В браузере это API из стандарта HTML, в Node.js — своё API ноды.

```js
'use strict'

var obj = {
  name: 'User',
  logThis() {
    console.log('this is:', this)
  },
}

setTimeout(obj.logThis, 1000)
```

В браузере `this` будет ссылаться на глобальный объект `window`. Так задаёт стандарт HTML, строгий режим и модули на это не влияют. В Node.js `this` будет ссылаться на объект `Timeout` ноды.

Совет для собеседования: если спросили про `this` во внешнем API, скажите, что API задаёт `this` как хочет. Исключения — стрелочные функции и `this`, закреплённый через `bind()`. Точное значение ищут в документации API.
