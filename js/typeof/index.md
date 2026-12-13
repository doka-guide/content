---
title: "Оператор `typeof`"
description: "Возвращает строку с типом значения. Как проверить тип данных в JavaScript и где typeof ошибается"
baseline:
  - group: javascript
    features:
      - javascript.operators.typeof
authors:
  - drakesbot12
  - solarrust
keywords:
  - typeof
  - оператор typeof
  - проверка типа
  - тип данных
  - javascript typeof
  - null typeof
related:
  - js/typecasting
  - js/number
  - js/instanceof
tags:
  - doka
---

## Кратко

Оператор `typeof` возвращает строку с типом значения. С ним легко проверить, с чем мы имеем дело: с числом, строкой, функцией или чем-то другим.

## Пример

Нажмите на значение или введите своё выражение. Демка покажет, что вернёт `typeof`:

<iframe title="Демо typeof" src="demos/basic/" height="560"></iframe>

## Как пишется

`typeof` — унарный оператор. Он работает с одним операндом и пишется перед ним:

```js
typeof 42 // 'number'
```

Скобки после `typeof` необязательны. Если их поставить, они сгруппируют выражение, как в арифметике. Это важно, когда справа несколько операций: `typeof` выполняется раньше сложения.

```js
typeof 1 + 'a'   // 'numbera'
typeof (1 + 'a') // 'string'
```

В первой строке `typeof 1` вернул `'number'`, а потом к этой строке прибавилась `'a'`.

`typeof` всегда возвращает строку. Возможных значений восемь:

- `'number'` — для чисел, в том числе `NaN` и `Infinity`;
- `'string'` — для строк;
- `'boolean'` — для `true` и `false`;
- `'undefined'` — для [`undefined`](/js/undefined/) и необъявленных переменных;
- `'bigint'` — для [больших целых чисел](/js/bigint/);
- `'symbol'` — для [символов](/js/symbol/);
- `'function'` — для функций и классов;
- `'object'` — для объектов, массивов, дат и [`null`](/js/null-primitive/).

## Как понять

### Проверка типа

Чаще всего `typeof` проверяет, что в функцию пришло значение нужного типа:

```js
function greet(name) {
  if (typeof name === 'string') {
    console.log(`Привет, ${name}!`)
  } else {
    console.log('Привет, незнакомец!')
  }
}

greet('Алиса')
// Привет, Алиса!
greet(42)
// Привет, незнакомец!
```

Так же удобно проверять колбэк перед вызовом:

```js
function doSomething(callback) {
  if (typeof callback === 'function') {
    callback()
  }
}
```

### Необъявленные переменные

Обращение к необъявленной переменной выбрасывает ошибку `ReferenceError`. А `typeof` вернёт `'undefined'` без ошибки:

```js
typeof notDeclared // 'undefined'
notDeclared        // ReferenceError: notDeclared is not defined
```

Так проверяют глобальные переменные, которых может не быть в окружении. Например, в коде, который работает и в браузере, и в Node.js:

```js
if (typeof window !== 'undefined') {
  console.log('Код выполняется в браузере')
}
```

`typeof` не отличает необъявленную переменную от объявленной со значением `undefined`. В обоих случаях он вернёт `'undefined'`:

```js
let declared
typeof declared // 'undefined'
```

У переменных `let`, `const` и у классов есть исключение. До строки с объявлением они находятся во [временной мёртвой зоне](/js/var-let/), и `typeof` выбросит ошибку:

```js
typeof user
// ReferenceError: Cannot access 'user' before initialization
let user = 'Алиса'
```

### Чего не умеет `typeof`

#### Отличать `null` от объекта

`typeof null` возвращает `'object'`, хотя `null` — примитив. Так повелось с первой версии JavaScript. Тип значения там хранился в нескольких битах, и у объектов он был нулевым. `null` хранился как пустая ссылка из одних нулей, поэтому тоже получал тип объекта.

Исправить это уже нельзя: сломается старый код. Предложение поменять результат на `'null'` отклонили. Проверяйте `null` строгим сравнением: `value === null`.

#### Отличать объекты друг от друга

Почти для всех объектов, кроме функций, `typeof` вернёт `'object'`. Он не отличит массив от обычного объекта, дату от регулярного выражения, а объект-обёртку над строкой — от любого другого объекта:

```js
typeof [1, 2, 3]       // 'object'
typeof new Date()      // 'object'
typeof /doka/          // 'object'
typeof new String('a') // 'object'
typeof 'a'             // 'string'
```

Для таких проверок используйте [`Array.isArray()`](/js/array-isarray/) и [`instanceof`](/js/instanceof/):

```js
Array.isArray([1, 2, 3])   // true
new Date() instanceof Date // true
```

## Подсказки

💡 Чтобы проверить, что значение — объект, исключите `null`: `typeof value === 'object' && value !== null`. Функции такое условие не пропустит, хотя они тоже объекты. Если функции нужны, добавьте `|| typeof value === 'function'`.

💡 В TypeScript у `typeof` есть второе значение. В аннотации типа он берёт тип из переменной: `let copy: typeof user`. В обычных выражениях это тот же оператор JavaScript.

💡 `typeof document.all` возвращает `'undefined'`, хотя `document.all` существует. Это намеренное исключение в стандарте: так старые сайты, которые проверяют `document.all`, работают в современных браузерах.
