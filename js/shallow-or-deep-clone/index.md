---
title: "Поверхностное и глубокое копирование"
description: "При копировании объектов и массивов в JavaScript, данные копируются только на один уровень вглубь."
authors:
  - nlopin
contributors:
  - vitya-ne
  - solarrust
keywords:
  - structuredClone
  - deep clone
related:
  - js/spread
  - js/ref-type-vs-value-type
  - js/objects-objects-everywhere
tags:
  - article
---

## Кратко

При копировании объекта, его примитивные свойства (числа, строки, булевы значения) дублируются, а вложенные объекты (nested properties) остаются общими с оригиналом в виде ссылок. Этот тип копирования называется _поверхностным_ (shallow). Например, если объект содержит поле с массивом, то при поверхностном копировании это поле будет ссылаться на тот же массив, что и в оригинале.

Если необходимо полностью скопировать сложную структуру данных, например, массив объектов, то нужно делать _глубокое_ (deep) или полное копирование данных.

## Как понять

### Проблема поверхностного копирования

Поверхностное копирование работает быстро и в большинстве случаев его достаточно. Проблемы появляются, когда приходится копировать вложенные структуры:

```js
const itemsInCart = [
  { product: 'Носки', quantity: 3 },
  { product: 'Штаны', quantity: 1 },
  { product: 'Кепка', quantity: 1 },
]

const clonedCart = [...itemsInCart]
```

Если изменять элементы этой структуры после копирования, то эти изменения будут также видны в исходной структуре. Такое поведение называется _мутацией вложенных свойств_:

```js
clonedCart[1].quantity = 5

console.log(clonedCart)
// [
//    { product: 'Носки', quantity: 3 },
//    { product: 'Штаны', quantity: 5 },
//    { product: 'Кепка', quantity: 1 },
// ]

console.log(itemsInCart)
// [
//    { product: 'Носки', quantity: 3 },
//    { product: 'Штаны', quantity: 5 },
//    { product: 'Кепка', quantity: 1 },
// ]
```

Непримитивные типы данных, такие как массивы и объекты, хранятся [по ссылке](/js/ref-type-vs-value-type/#ssylochnye-tipy-dannyh). Так как копирование происходит только на один уровень вглубь, то при копировании массива происходит копирование _ссылок на старые объекты_ в новый массив.

В итоге получается картина, когда элементы разных массивов равны, так как ссылаются на одни и те же объекты в памяти:

```js
console.log(itemsInCart[1] === clonedCart[1])
// true
```

![Результат поверхностного копирования массива](images/shallow.png)

### Как получить глубокую копию

Существует несколько способов выполнить глубокое копирование:

- собственная функция копирования;
- глобальная функция `structuredClone()`;
- преобразование с помощью функций `JSON.stringify()` и `JSON.parse()`;
- сторонние библиотечные функции, например `cloneDeep()` из библиотеки `lodash`.

У каждого способа есть свои ограничения, потому что не все объекты могут быть полностью клонированы.

### Своя функция копирования объектов

Можно написать свою функцию глубокого копирования. Скорее всего ваша функция будет [рекурсивной](/js/recursion/), и она будет работать только для конкретных данных — написать универсальную функцию не так-то просто.

Создадим, для примера, функцию копирования простых объектов (plain object) или массивов:

```js
function createCopy(object) {
  if (object === null || typeof object !== 'object') {
    return object
  }

  const proto = Object.getPrototypeOf(object)
  const isPlain = proto === Object.prototype || proto === null
  if (!isPlain && !Array.isArray(object)) {
    return object
  }

  const keys = Object.keys(object)
  const clonedObject = keys.reduce((acc, key) => {
    acc[key] = createCopy(object[key])
    return acc
  }, Array.isArray(object) ? [] : {})
  return clonedObject
}
```

Функция `createCopy()` подойдёт для копирования при условии, что исходный объект:

- содержит в качестве значений вложенные массивы, простые объекты или примитивы;
- не содержит [Symbol](/js/symbol/)-ключи;
- не содержит циклических ссылок;
- не наследует изменений в прототипах.

### Глобальная функция `structuredClone()`

Во многих случаях предпочтительным будет применить глобальную функцию [`structuredClone()`](https://html.spec.whatwg.org/multipage/structured-data.html#dom-structuredclone). Она не описывается спецификацией ECMAScript (и поэтому не является частью языка), но доступна в браузерах благодаря Web API, а также реализована в Node.js и в других средах исполнения кода.

```js
const deep = structuredClone(itemsInCart)
console.log(itemsInCart[1] === deep[1])
// false
```

Функция `structuredClone(value, options)` принимает два аргумента:

- `value` — значение, которое нужно скопировать;
- `options` — необязательный объект с настройками: в свойстве `transfer` передают массив объектов, которые нужно переместить, а не скопировать.

`structuredClone()` возвращает глубокую копию и корректно обрабатывает циклические ссылки. Она умеет копировать:

- примитивы, кроме `Symbol`;
- простые объекты и массивы;
- [`Date`](/js/date/), [`Map`](/js/map/), [`Set`](/js/set/) и регулярные выражения;
- [`ArrayBuffer`](/js/array-buffer/), [`DataView`](/js/data-view/) и [типизированные массивы](/js/typed-array/);
- [встроенные ошибки](/js/errors/), например `Error` и `TypeError`;
- некоторые объекты браузерных API, например `Blob`, `File` и `ImageData`.

Некоторые объекты, например `ArrayBuffer`, можно не копировать, а переместить от исходного объекта к копии. Их называют перемещаемыми (_transferable objects_). А `ReadableStream` можно только переместить.

После перемещения ресурс доступен только новому владельцу. Например, если передать [веб-воркеру](/js/web-workers/) буфер типизированного массива через `transfer`, основной поток больше не сможет прочитать эти данные.

Рассмотрим на примере, как `structuredClone()` помогает перемещать ReadableStream-данные при копировании. Тексты ошибок в примерах — из Node.js, в браузерах они отличаются:

```js
// Создадим поток данных
const stream = new ReadableStream({
  start(controller) {
    controller.enqueue("<header>")
    controller.enqueue("<main>")
    controller.enqueue("<footer>")
    controller.close()
  }
})

// Добавим поток к объекту
const obj = { stream }

// Копируем объект с передачей (transfer) потока
const cloned = structuredClone(obj, { transfer: [obj.stream] })

try {
  // Попытаемся получить данные потока из оригинального объекта
  const reader1 = obj.stream.getReader()
  const chunk = await reader1.read()
  console.log('Читаем поток из оригинала:', chunk)
} catch (e) {
  console.log('Ошибка доступа к потоку:', e.message)
}
// Ошибка доступа к потоку:
// Invalid state: ReadableStream is locked

// Получим данные потока из копии объекта
const reader2 = cloned.stream.getReader()
console.log('Читаем поток из копии:')

while (true) {
  const { value, done } = await reader2.read()
  if (done) break

  console.log(value)
}
// <header>
// <main>
// <footer>
```

В Safari потоки можно перемещать начиная с версии 27.

Если попытаться выполнить копирование объекта без указания перемещаемого ресурса, получим ошибку:

```js
const obj = { stream }
const cloned = structuredClone(obj)
// DataCloneError: Object that needs transfer was found
// in message but not listed in transferList
```

Выполнение `structuredClone()` завершится ошибкой `DataCloneError`, если копируемый объект содержит:

- DOM-элементы;
- `Function`;
- `Symbol`-значения;
- объекты [`WeakMap`](/js/collection-weakmap/), [`WeakSet`](/js/weak-set/) и [`WeakRef`](/js/weak-ref/);
- [промисы](/js/promise/);
- `Proxy`-объекты;
- объекты браузерных API, которые не умеют копироваться, например `URL` и [`FormData`](/js/form-data/).

В копии не сохранятся:

- `Symbol`-ключи и неперечисляемые свойства;
- прототип: копия экземпляра класса будет обычным объектом без методов класса;
- приватные поля экземпляров классов;
- геттеры и сеттеры: вместо геттера в копии будет значение, которое он вернул;
- [дескрипторы свойств](/js/descriptors/): запрет на изменение пропадёт, и копию замороженного объекта можно менять.

### Преобразование с помощью функций `JSON.stringify()` и `JSON.parse()`

Ещё один способ глубокого копирования звучит достаточно глупо — нужно сериализовать копируемый объект в JSON и тут же распарсить его. В результате появится полная копия объекта:

```js
const clonedCart = JSON.parse(JSON.stringify(itemsInCart))
console.log(itemsInCart[1] === clonedCart[1])
// false
```

![Результат глубокого копирования массива](images/deep.png)

У этого метода есть свои ограничения — копируемые данные должны быть сериализуемы (Serializable).

Вот примеры несериализуемых значений: `undefined`, функция, [Symbol](/js/symbol/).

Массивы и объекты - сериализуемы. Что будет если у них в качестве ключа или значения будут несериализуемые данные?

- для массивов: такие значения будут превращены в null;
- для объектов: такие значения будут опущены, а если symbol является ключом объекта, то он будет проигнорирован, даже при использовании функции `replacer`.

Подробнее об ограничениях `JSON.stringify()` можно прочитать в статье [JSON](/tools/json/#kak-ponyat)

```js
const arr = [
  undefined,
  function() { console.log('aaa') },
  Symbol("foo"),
]
const copyArr = JSON.parse(JSON.stringify(arr))

console.log(copyArr)
// [null, null, null]

const obj = {
  a: undefined,
  method: () => {},
  [Symbol("foo")]: "foo",
}
const json = JSON.stringify(obj, function(k, v) {
  if (typeof k === 'symbol') {
    return 'символ'
  }

  return v
})
const copyObj = JSON.parse(json)

console.log(copyObj)
// {}
```

### Метод `cloneDeep()`

Можно воспользоваться готовыми решениями, например, методом [`_.cloneDeep()`](https://lodash.com/docs/4.17.15#cloneDeep) из библиотеки _lodash_. Он надёжен и используется в десятках тысяч проектов каждый день. Кстати, изучить его реализацию можно на [GitHub](https://github.com/lodash/lodash/blob/main/lodash.js#L2662).

```js
import cloneDeep from 'lodash.clonedeep'

const clonedCart = cloneDeep(itemsInCart)
console.log(itemsInCart[1] === clonedCart[1])
// false
```

Метод `cloneDeep()` не вызовет ошибки при копировании объекта, который содержит функции, `Symbol`-значения или циклические ссылки. А вот `structuredClone()` выбросит ошибку на функциях и `Symbol`-значениях, `JSON.stringify()` — на циклических ссылках.

`cloneDeep()` корректно сохраняет ссылку на прототип исходного объекта. Это может быть важным при копировании объекта-экземпляра класса:

```js
import cloneDeep from 'lodash.clonedeep'

class Person {
    constructor(name) {
        this.name = name
    }
}

const person = new Person('Адам')
// Создадим копию объекта с помощью cloneDeep()
const clonedPerson1 = cloneDeep(person)
// Проверим принадлежность копии объекта к классу Person
console.log(clonedPerson1 instanceof Person)
// true

// Создадим копию объекта с помощью structuredClone()
const clonedPerson2 = structuredClone(person)
// Проверим принадлежность копии объекта к классу Person
console.log(clonedPerson2 instanceof Person)
// false
```

Метод `cloneDeep()` имеет некоторые ограничения. По ссылке сохраняются:

  - DOM-элементы;
  - `Symbol`;
  - `Function`;
  - `WeakMap`-объекты;
  - `WeakSet`-объекты.
