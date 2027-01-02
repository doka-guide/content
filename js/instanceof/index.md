---
title: "Оператор `instanceof`"
description: "Проверяет, есть ли прототип класса в цепочке прототипов объекта. Как отличить один тип объекта от другого и где instanceof ошибается"
baseline:
  - group: javascript
    features:
      - javascript.operators.instanceof
authors:
  - drakesbot12
  - solarrust
contributors:
  - vitya-ne
keywords:
  - instanceof
  - оператор instanceof
  - проверка типа объекта
  - классы javascript
  - наследование javascript
  - prototype
related:
  - js/typeof
  - js/function
  - js/object
tags:
  - doka
---

## Кратко

Оператор `instanceof` проверяет, относится ли объект к классу или функции-конструктору. Он возвращает `true`, если `prototype` конструктора есть в цепочке прототипов объекта. Обычно это значит, что объект создан этим конструктором или его наследником.

## Пример

Нажмите на пару или введите объект и конструктор. Демка покажет, что вернёт `instanceof`:

<iframe title="Демо instanceof" src="demos/basic/" height="540"></iframe>

## Как пишется

`instanceof` — бинарный оператор: слева объект, справа класс или функция-конструктор.

```js
объект instanceof Конструктор
```

Оператор берёт `Конструктор.prototype` и ищет его в цепочке прототипов объекта. Нашёл — возвращает `true`. Дошёл до конца цепочки и не нашёл — возвращает `false`.

```js
class Animal {}
class Dog extends Animal {}

const rex = new Dog()

rex instanceof Dog    // true
rex instanceof Animal // true
rex instanceof Object // true
```

В цепочке у `rex` три прототипа: `Dog.prototype`, `Animal.prototype` и `Object.prototype`. Поэтому все три проверки вернут `true`.

Справа нужна функция с объектом в свойстве `prototype`. У [стрелочной функции](/js/arrow-function/) такого свойства нет, а обычный объект — не функция. В обоих случаях будет ошибка:

```js
const arrow = () => {}

rex instanceof arrow // TypeError
rex instanceof {}    // TypeError
```

☝️ Обратите внимание, это поведение можно изменить с помощью [Symbol.hasInstance](#symbol.hasinstance)

## Как понять

### Для чего нужен

`instanceof` помогает отличить один тип объекта от другого. Например, по-разному обработать разные [ошибки](/js/errors/):

```js
try {
  null.name
} catch (error) {
  if (error instanceof TypeError) {
    console.log('Ошибка типа')
  } else if (error instanceof RangeError) {
    console.log('Выход за пределы')
  } else {
    console.log('Другая ошибка')
  }
}
// Ошибка типа
```

`instanceof` работает и со старыми функциями-конструкторами:

```js
function Person(name) {
  this.name = name
}

const alice = new Person('Алиса')
alice instanceof Person // true
alice instanceof Object // true
```

### Цепочка, а не конструктор

`instanceof` не знает, каким конструктором создали объект. В момент проверки он смотрит на цепочку прототипов:

```js
function Cat() {}

const tom = Object.create(Cat.prototype)
tom instanceof Cat // true

const kitty = new Cat()
Cat.prototype = {}
kitty instanceof Cat // false
```

Объект `tom` создан без вызова `Cat`, но его прототипом назначен `Cat.prototype`. А у `kitty` остался старый прототип, который заменили после создания объекта.

У объекта, созданного с помощью `Object.create(null)` цепочка прототипов пустая: в ней нет даже `Object.prototype`:

```js
const dict = Object.create(null)
dict instanceof Object // false
```

### Примитивы

Если слева примитив, `instanceof` сразу возвращает `false` и в цепочку прототипов не заглядывает:

```js
42 instanceof Number       // false
'строка' instanceof String // false
true instanceof Boolean    // false
```

`true` вернётся, только если создать объект-обёртку через `new`. Такие обёртки ведут себя не как примитивы, поэтому в коде их не используют. Тип примитива проверяйте через [`typeof`](/js/typeof/):

```js
new Number(42) instanceof Number // true
typeof new Number(42)            // 'object'
typeof 42                        // 'number'
```

### Массивы из других окон

Массивы — объекты, поэтому для массива `true` вернут и `instanceof Array`, и `instanceof Object`:

```js
[1, 2, 3] instanceof Array  // true
[1, 2, 3] instanceof Object // true
```

Но у каждого окна свои глобальные объекты. В [`<iframe>`](/html/iframe/) свой `Array` и свой `Array.prototype`. Массив из фрейма не пройдёт проверку `instanceof Array` на основной странице. Пример сработает, только если фрейм открыт с того же домена, что и страница:

```js
const frame = document.querySelector('iframe')
const FrameArray = frame.contentWindow.Array
const numbers = FrameArray.of(1, 2, 3)

numbers instanceof Array   // false
Array.isArray(numbers)     // true
```

Поэтому массивы надёжнее проверять через [`Array.isArray()`](/js/array-isarray/). С ошибками то же самое: ошибка из фрейма не пройдёт проверку `instanceof Error`.

### `Symbol.hasInstance`

Класс может сам решать, что считать своим экземпляром. Для этого у него задают статический метод с [символом](/js/symbol/) `Symbol.hasInstance`. `instanceof` вызовет этот метод, а цепочку прототипов проверять не станет:

```js
class Even {
  static [Symbol.hasInstance](value) {
    return value % 2 === 0
  }
}

2 instanceof Even // true
3 instanceof Even // false
```

Добавить метод `Symbol.hasInstance` можно обычному объекту и даже стрелочной функции. Это позволяет вызывать оператор `instanceof` без ошибки TypeError:

```js
class Human {}

// Объект-экземпляр класса
const terminator = new Human()

// Простой объект
const T800 = {}

// Стрелочная функция
const isRobot = () => {}

// Добавим метод Symbol.hasInstance к объекту
T800[Symbol.hasInstance] = function(value) {
    return true
}

// Добавим метод Symbol.hasInstance к стрелочной функции
Object.defineProperty(isRobot, Symbol.hasInstance, {
  value: function(value) {
    return true
  }
})

// Объект T800 - это не функция,
// но instanceof не вызовет ошибки
console.log(terminator instanceof T800); // true

// У стрелочной функции нет объекта-прототипа,
// но instanceof не вызовет ошибки
console.log(terminator instanceof isRobot) // true
```

`instanceof` может вернуть `true` даже для примитива. В обычном коде это встречается редко.

### Связанные функции

Выше мы упоминали, что попытка вызвать `instaceof` для функции без прототипа-объекта вызывает ошибку TypeError:

```js
// Функция-конструктор
function Person(name) {
  this.name = name
}

const user = new Person();

Person.prototype = null;

console.log(user instanceof Person); // TypeError
```

Из этого правила есть исключение — связанная (bound) функция. Связанная функция — это результат вызова [.bind()](/js/bind-call-apply/#bind). `instanceof` умеет обрабатывать связанную функцию даже если у неё нет прототипа:

```js
// Функция-конструктор
function Person(name) {
  this.name = name
}

const user = new Person();

// Связанная функция
const NewPerson =  Person.bind(null);

// У исходной функции есть прототип
console.log(Person.hasOwnProperty('prototype')); // true
// У связанной функции нет прототипа
console.log(NewPerson.hasOwnProperty('prototype')); // false

// Проверка не вызывает ошибки
console.log(user instanceof NewPerson); // true
```

Связанная функция имеет внутренний слот [[BoundTargetFunction]], благодаря которому `instanceof` перенаправляет проверку на исходную функцию.

## Подсказки

💡 Для примитивов используйте `typeof`, для объектов — `instanceof`.

💡 Отрицание пишите со скобками: `!(user instanceof Admin)`. Без скобок сначала выполнится `!user` и даст `true` или `false`. Слева окажется примитив, и `instanceof` всегда вернёт `false`.

💡 [Промисы](/js/promise/) из разных библиотек и фреймов не пройдут проверку `instanceof Promise`. Чтобы принять любой промис, проверьте метод `then`: `typeof value?.then === 'function'`.
