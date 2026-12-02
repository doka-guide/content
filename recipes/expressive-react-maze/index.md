---
title: "Выразительный React: интерактивность на клиенте"
description: "Создаём интерактивные компоненты на React"
authors:
  - hellsquirrel
contributors:
  - vitya-ne
  - solarrust
related:
  - tools/react-and-alternatives
  - tools/web-server
  - recipes/expressive-react-rectangle
tags:
  - article
---

В статье описан один из стандартных подходов к созданию React-приложения.

<aside>

💡 Эта статья — продолжение серии «Выразительный React». В предыдущей статье «[Выразительный React: простые компоненты на сервере](/recipes/expressive-react-rectangle/)» была показана техника SSR (Server-Side Rendering). В ней разбирались определения, которые пригодятся при чтении этой статьи.

</aside>

## Собираем требования

Даже очень маленький проект лучше всего начинать со сбора [функциональных требований](https://en.wikipedia.org/wiki/Functional_requirement). Часто требования изменяются со временем. Главное, чтобы всем, кто занимается проектом, были известны _текущие_ требования.

В предыдущей статье мы создали прямоугольник с собачкой. Кажется, собачке скучно просто сидеть в прямоугольнике. Чтобы собачке стало веселее, давайте выдадим ей мячик и сложное задание 🙂

В результате получатся следующие требования:

1. В прямоугольнике находятся собачка и мячик. Размер прямоугольника — 20 на 20 попугаев.
1. Собачка находится в левом верхнем углу прямоугольника, а мячик — в левом нижнем.
1. Пользователь может добавлять и убирать горизонтальные стенки случайного размера, чтобы получился лабиринт. Размер стенки — от 1 до 19 попугаев. Так игра будет честной и собачка всегда сможет добраться до мячика.
1. Собачка может двигаться только вниз, влево и вправо.
1. Когда лабиринт готов, собачка бежит за мячиком.
1. Можно сбросить состояние лабиринта и начать всё заново.

Обратите внимание, что эти требования достаточно расплывчаты. Нигде не описано, что значит «собачка бежит за мячиком», или как определить, что «лабиринт готов». Это типичный пример работы над проектом. Требования — это лишь ограничения вашей системы, а команде инженеров предстоит решить, как их реализовать.

## Первоначальная настройка

Если вы прочитали предыдущую статью, у вас уже установлен Node.js и вы знаете, что делать на Windows. Если нет, установите его. Vite 8 работает с Node.js версии 20.19 и выше или 22.12 и выше.

<aside>

📝 Здесь и далее предполагаем, что вы используете macOS, Linux или Windows с WSL.

</aside>

React-приложение нуждается в сборке. Сборщиков очень много, используем [Vite](https://vite.dev/) с React и TypeScript.

<aside>

✌️ Vite читается как «вит».

</aside>

Создайте проект несколькими командами:

```bash
npm create vite@latest expressive-react-maze -- \
  --template react-ts --no-interactive
cd expressive-react-maze
npm install
npm run dev
```

У Vite есть несколько шаблонов. Флаг `--template react-ts` выбирает шаблон с React и TypeScript, а флаг `--no-interactive` отключает вопросы в терминале: Vite создаст проект с настройками по умолчанию.

После установки зависимостей Vite запустит dev-сервер и напечатает в консоли адрес приложения. Откройте его в браузере и полюбуйтесь на логотип Vite и React.

## Копируем

Перенесём наработки из предыдущей статьи в новый проект. Создадим файл _src/Rectangle.tsx_ и добавим в него следующий код:

```tsx
export const Rectangle = () => (
  <div style={{ border: '1px solid brown' }}>🐶</div>
)
```

Отобразим компонент, для этого отредактируем файл _src/App.tsx_:

```tsx
import { Rectangle } from './Rectangle'

const App = () => (
  <div>
    <h1>Собачка и мячик</h1>
    <Rectangle />
  </div>
)

export default App
```

Также удалим всё содержимое файлов _src/App.css_ и _src/index.css_. У нас будет свой стиль!

## Создаём нужные компоненты

Сейчас прямоугольник — это один большой компонент. Выполним рефакторинг и выделим из компонента `Rectangle` три новых компонента:

- `Dog` — собачка;
- `Ball` — мячик;
- `Maze` — лабиринт.

Создадим файлы _src/Dog.tsx_, _src/Ball.tsx_ и _src/Maze.tsx_ и добавим в них следующий код:

```tsx
// Dog.tsx
export const Dog = () => <div>🐶</div>
```

```tsx
// Ball.tsx
export const Ball = () => <div>🎾</div>
```

```tsx
// Maze.tsx
export const Maze = () => <div>Тут будет лабиринт</div>
```

## Добавляем компоненты в прямоугольник

Компонент `Rectangle` будет служить _контейнером_ для мячика, собачки и лабиринта. Чтобы этого добиться, нужно добавить в файл _src/Rectangle.tsx_ свойство [`children`](https://react.dev/learn/passing-props-to-a-component#passing-jsx-as-children). В это свойство React передаёт всё, что вложено в компонент. С его помощью можно определить, как будут отображаться вложенные компоненты.

```tsx
import type { ReactNode } from 'react'

type Props = {
  children: ReactNode
}

export const Rectangle = ({ children }: Props) => (
  <div style={{ border: '1px solid brown' }}>{children}</div>
)
```

**`ReactNode`** — это тип, означающий «всё, что может отрендерить React».

Типизировать React-компоненты очень просто. Достаточно описать аргументы функции-компонента.

<details>
  <summary>Особенности передачи компонента</summary>

  Компонент можно передать как любое другое свойство. Например, вот так:

  ```tsx
  <Rectangle dog={<Dog />} maze={<Maze />} />
  ```

  При этом код компонента `Rectangle` может выглядеть так:

  ```tsx
  type Props = {
    dog: ReactNode
    maze: ReactNode
  }

  export const Rectangle = ({ dog, maze }: Props) => (
    <div style={{ border: '1px solid brown' }}>
      {dog}
      {maze}
    </div>
  )
  ```

</details>

Теперь обновим _src/App.tsx_, чтобы собрать все компоненты вместе:

```tsx
import { Ball } from './Ball'
import { Dog } from './Dog'
import { Maze } from './Maze'
import { Rectangle } from './Rectangle'

const App = () => (
  <div>
    <h1>Собачка и мячик</h1>
    <Rectangle>
      <Dog />
      <Ball />
      <Maze />
    </Rectangle>
  </div>
)

export default App
```

### Строим лабиринт

Лабиринт — самый сложный компонент из всех. Чтобы разобраться в лабиринте, потребуется решить вопрос с «🦜». Попугаями задают размер стенок лабиринта и размер поля.

Если одну функциональность используют несколько компонентов, вынесите её в общее место. Тогда она будет доступна всем компонентам.

Создадим простую функцию-конвертер попугаев в пиксели.

```ts
// src/units.ts
const pixelsInParrot = 20
export const parrotsToPixels = (parrots: number) =>
  parrots * pixelsInParrot
```

Кроме этого, полезно завести файлик с константами. В больших проектах этот файлик быстро разрастётся и превратится в папку.

```ts
// src/constants.ts
export const fieldSize = 20
export const maxWallLength = 19
export const minWallLength = 1
```

Код для отображения лабиринта будет выглядеть так. К коду прилагаются замечательные стили. Не торопитесь читать дальше, попробуйте разобраться, что тут происходит.

```tsx
import { fieldSize } from './constants'
import { parrotsToPixels } from './units'
import styles from './Maze.module.css'

export const Maze = () => {
  const size = parrotsToPixels(fieldSize)

  return (
    <div
      style={{
        width: size,
        height: size,
      }}
      className={styles.maze}
    >
      {Array.from({ length: fieldSize }, (_, i) => (
        <button
          key={i}
          style={{ height: parrotsToPixels(1) }}
          className={styles.button}
          aria-label={`Стенка в строке ${i + 1}`}
        >
          {/* Тут может быть стенка */}
        </button>
      ))}
    </div>
  )
}
```

```css
/* src/Maze.module.css */
.maze {
  border: 1px solid brown;
  display: flex;
  flex-direction: column;
}

.button {
  background-color: transparent;
  border: none;
  cursor: pointer;
  width: 100%;
  display: flex;
  align-items: center;
  position: relative;
  margin: 0;
  padding: 0;

  &:hover {
    background-color: #f0f0f0;
  }
}

.wall {
  background-color: black;
  height: 2px;
  position: relative;
}
```

Обратите внимание, как добавляются стили. Мы описываем их в файле _Maze.module.css_ и импортируем в компонент. Имя файла может быть любым, но оно должно заканчиваться на _.module.css_.

Для таких файлов Vite делает имя каждого класса уникальным. Например, класс `maze` превратится в `_maze_1bw28_2`: имя класса, хеш и номер строки. Поэтому в разных файлах стилей можно брать одинаковые имена классов: стили не смешаются.

<aside>

☝️ Vite строит уникальные имена классов по своему шаблону. Можно добавить в файл настройки _vite.config.ts_ параметр [`css.modules.generateScopedName`](https://vite.dev/config/shared-options#css-modules), чтобы изменить этот шаблон.

</aside>

Чтобы зафиксировать размер кнопок и лабиринта, мы передаём размер поля в специальный атрибут `style`. В React можно передавать стили в виде объекта, где ключи — это CSS-свойства, а значения — их значения 🤷‍♀️. Здесь мы устанавливаем ширину и высоту лабиринта равными 20 попугаям. У такой передачи есть несколько особенностей:

1. Можно передавать значения размеров числом, в пикселях. Стиль автоматически преобразуется в строку.
1. Названия стилей соответствуют JavaScript-названиям стилей. Как если бы вы устанавливали стили через свойство `style`.

Генерируем массив кнопок функцией [`Array.from()`](/js/array-from/). В JSX массив можно передать в `children` вместо одного элемента.

У кнопок нет текста, поэтому мы даём им имя через атрибут [`aria-label`](/a11y/aria-label/). Без него скринридер прочитает просто «кнопка».

Обратите внимание на свойство `key`. Это очень важное свойство. Оно должно быть уникальным для каждого элемента.

<aside>

Уникальность свойства `key` должна соблюдаться для всех соседних элементов. Это значит, что элементы _внутри_ одного списка должны иметь уникальные ключи, но элементы в разных списках могут иметь одинаковые ключи.

Есть несколько важных правил при создании ключей:

1. Не пытайтесь генерировать уникальные ключи на каждом рендере (например, используя `Math.random()`). Можно представить ситуацию с ключами так: React привязывает ключи к элементам. Если у элемента изменился ключ, React считает его новым элементом.
1. Используйте индексы в качестве ключей, только если вы уверены, что в вашем списке не будет изменений.

Подробнее про свойство `key` можно прочитать в [документации React](https://react.dev/learn/rendering-lists#keeping-list-items-in-order-with-key).

</aside>

Стенки лабиринта будут добавляться при клике на соответствующую часть лабиринта (не просто так мы сделали её кнопкой). Чтобы добиться этого результата, нужно познакомиться ещё с одним понятием — хуком `useState`.

## Состояние компонента

Хук [`useState`](https://react.dev/reference/react/useState) позволяет определить переменную-состояние и даёт функцию для изменения этого состояния. React гарантирует, что после изменения состояния заново выполнит рендер компонента, но не гарантирует, что это произойдёт мгновенно. Если новое значение равно старому по [`Object.is()`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Object/is), React обычно пропускает рендер.

<aside>

☝️ Иногда эту идею объясняют так: «При вызове функции-установщика состояния React сразу рендерит компонент заново». Это неверно.

</aside>

Будем хранить в переменной-состоянии все стенки лабиринта. При клике на соответствующую часть лабиринта будем добавлять случайную стенку, такую, чтобы собачка могла добраться до мячика.

Попробуйте разобраться, что происходит в примере кода ниже. Если чуть-чуть получится — отлично, если нет — это нормально. К React надо привыкнуть 🙂 Чуть ниже будет подробное объяснение.

```tsx
import {
  fieldSize,
  maxWallLength,
  minWallLength,
} from './constants'
import { parrotsToPixels } from './units'
import { useCallback, useState } from 'react'
import styles from './Maze.module.css'

type Wall = {
  left: number
  width: number
}

const randomInt = (minVal: number, maxVal: number) =>
  Math.floor(Math.random() * (maxVal - minVal + 1)) + minVal

const generateNewWall = (): Wall => {
  const width = randomInt(minWallLength, maxWallLength)
  const alignLeft = Math.random() > 0.5

  return {
    left: alignLeft ? 0 : fieldSize - width,
    width,
  }
}

export const Maze = () => {
  const size = parrotsToPixels(fieldSize)
  const [walls, setWalls] = useState<Wall[]>(
    () => Array.from({ length: fieldSize }, () => ({
      left: 0,
      width: 0,
    })),
  )

  const toggleWall = useCallback((mazeRow: number) => {
    setWalls((walls) =>
      walls.map((wall, i) => {
        if (i === mazeRow) {
          if (wall.width === 0) {
            return generateNewWall()
          } else {
            return {
              left: 0,
              width: 0,
            }
          }
        }
        return wall
      }),
    )
  }, [])

  return (
    <div
      style={{
        width: size,
        height: size,
      }}
      className={styles.maze}
    >
      {Array.from({ length: fieldSize }, (_, i) => (
        <button
          key={i}
          style={{ height: parrotsToPixels(1) }}
          className={styles.button}
          aria-label={`Стенка в строке ${i + 1}`}
          aria-pressed={walls[i].width > 0}
          onClick={() => toggleWall(i)}
        >
          <span
            className={styles.wall}
            style={{
              width: parrotsToPixels(walls[i].width),
              left: parrotsToPixels(walls[i].left),
            }}
          />
        </button>
      ))}
    </div>
  )
}
```

Часто бывает полезно сначала представить решение задачи и только потом его реализовывать. TypeScript отлично помогает зафиксировать подобное представление. Если вы заранее опишете сущности, с которыми будете работать, вам будет легче разработать реализацию.

В этом примере создаём тип `Wall`, он хранит стенку. Стенку задают два параметра: отступ от левого края лабиринта и длина.

Далее создаём несколько вспомогательных функций для генерации случайной стенки таким образом, чтобы собачка всегда могла пройти. Принимаем решение выравнивать стенку всегда либо по левому краю, либо по правому. Если стенка выравнивается по левому краю, то отступ от левого края будет равен нулю.

Далее используем хук [`useCallback`](https://react.dev/reference/react/useCallback). Он запоминает функцию `toggleWall`. Второй аргумент хука — массив зависимостей. Пока зависимости не изменились, React возвращает сохранённую функцию. У нас массив пустой, поэтому `toggleWall` почти всегда одна и та же.

Здесь `useCallback` не обязателен, код работает и без него. Хук ускоряет приложение, когда функцию передают в компонент, обёрнутый в [`memo`](https://react.dev/reference/react/memo), или в зависимости другого хука.

Теперь подробнее взглянем на установщик состояния `setWalls`. Его можно вызвать двумя способами:

1. Передать новое состояние.
1. Передать функцию-обновление. Она принимает текущее состояние и возвращает новое.

Нам подходит второй способ. Функция `toggleWall` создана один раз и видит `walls` только из первого рендера. А функция-обновление всегда получает актуальные стенки.

```ts
setWalls((walls) =>
  walls.map((wall, i) => {
    if (i === mazeRow) {
      if (wall.width === 0) {
        return generateNewWall()
      } else {
        return {
          left: 0,
          width: 0,
        }
      }
    }
    return wall
  }),
)
```

Здесь изменяем только ту часть лабиринта, на которую кликнул пользователь. Если в области клика стенки нет, то добавляем новую стенку. Если стенка есть, то удаляем её.

Атрибут [`aria-pressed`](/a11y/aria-pressed/) сообщает скринридеру, есть ли в строке стенка.

Лабиринт готов! Пора запустить собачку.

## Запускаем собачку?

Чтобы собачка переместилась к мячику, нужно рассчитать путь перемещения. Для этого надо знать состояние лабиринта. К сожалению, собачка и мячик находятся в разных компонентах. Состояние лабиринта скрыто в компоненте `Maze`. Чтобы поделиться им с собачкой, можно сделать несколько вещей:

1. Переместить собачку внутрь лабиринта.
1. Вытащить состояние из лабиринта в родительский компонент и передавать это состояние как свойство собачке и лабиринту.
1. Использовать контекст, чтобы сделать состояние доступным для всех компонентов.

Первый способ не самый изящный, но позволит добиться результата быстро. В следующих статьях рассмотрим другие варианты.

Убираем собачку из `Rectangle`, для этого изменяем файл _src/App.tsx_:

```tsx
// App.tsx
import { Ball } from './Ball'
import { Maze } from './Maze'
import { Rectangle } from './Rectangle'

const App = () => (
  <div>
    <h1>Собачка и мячик</h1>
    <Rectangle>
      {/* Тут была собачка, но она ушла в лабиринт */}
      <Maze />
      <Ball />
    </Rectangle>
  </div>
)

export default App
```

И добавляем собачку в `Maze`:

```tsx
// Maze.tsx
import { Dog } from './Dog'
//...
<>
  <Dog /> {/* 🐶 */}
  <div
    style={{
      width: size,
      height: size,
    }}
    className={styles.maze}
  >
    {/* Реализация лабиринта */}
  </div>
</>
```

Мы добавили собачку и завернули все элементы во фрагмент. Фрагмент не генерирует DOM-элемент, это удобный способ объединить несколько элементов в один.

## Ссылаемся на собачку

Добавим кнопку запуска собачки. Вы уже знаете, как добавлять новые компоненты. Добавим кнопку и обработчик клика в компонент `Maze`.

```tsx
// Maze.tsx

const getBall = useCallback(() => {
  console.log('Гав!')
}, [])

// Все остальные функции
<>
  <button onClick={getBall}>Апорт!</button>
  <Dog />  {/* 🐶 */}
  {/* Остальной код */}
</>
```

Кажется, что собачка пока не готова бежать за мячиком. Исправим ситуацию в обработчике `getBall`: воспользуемся JavaScript-анимацией. Это DOM API, поэтому нам нужен DOM-элемент собачки.

Тут пригодится хук [`useRef`](https://react.dev/reference/react/useRef). Он сохраняет значение при новом рендере, например ссылку на DOM-элемент. Изменение такого значения не вызывает новый рендер.

Сначала научим собачку работать со ссылками. Начиная с React 19, функциональный компонент получает [`ref` как обычное свойство](https://react.dev/blog/2024/12/05/react-19#ref-as-a-prop). Достаточно описать его в типе свойств и передать нужному DOM-элементу.

```tsx
// Dog.tsx
import type { Ref } from 'react'

type Props = {
  ref?: Ref<HTMLDivElement>
}

export const Dog = ({ ref }: Props) => <div ref={ref}>🐶</div>
```

<aside>

⚠️ В React 18 и более ранних версиях для этого нужна функция-обёртка [`forwardRef`](https://react.dev/reference/react/forwardRef). В React 19 она больше не нужна, а в одной из следующих версий её объявят устаревшей.

</aside>

Внутри компонента воспользуемся хуком `useRef`, чтобы получить доступ к DOM-элементу собачки в обработчике `getBall`.

```tsx
// Maze.tsx
import { useCallback, useState, useRef } from 'react'

// Все остальные функции

export const Maze = () => {
  const dogRef = useRef<HTMLDivElement>(null)

  // Все остальные функции
  <>
    <button onClick={getBall}>Апорт!</button>
    <Dog ref={dogRef} />
    {/* Остальной код */}
  </>
}
```

## Пишем вспомогательные функции

Самое трудное позади. Осталось написать несколько функций-утилит для запуска собачки. Как и прежде, спроектируем функции на TypeScript.

```tsx
type Point = {
  x: number
  y: number
}

const generatePathAroundWalls = (
  walls: Wall[],
  start: Point,
  end: Point,
): Point[] => {
  const path = [start]
  let x = start.x

  walls.forEach((wall, row) => {
    if (wall.width === 0) {
      return
    }

    const y = start.y + row + 0.5
    const gapX = wall.left === 0 ? wall.width : 0

    path.push({ x, y }, { x: gapX, y })
    x = gapX
  })

  path.push({ x, y: end.y }, end)
  return path
}

// Для анимации
const generateKeyframes = (path: Point[]) =>
  path.map(({ x, y }) => {
    const dx = parrotsToPixels(x)
    const dy = parrotsToPixels(y)

    return { transform: `translate(${dx}px, ${dy}px)` }
  })
```

Новый тип `Point` хранит координаты в попугаях. Функция `generatePathAroundWalls` строит путь собачки:

1. перед каждой стенкой собачка спускается прямо к ней;
1. бежит вбок к проходу;
1. под последней стенкой выбегает из лабиринта и бежит к мячику.

Так собачка двигается только вниз и вбок и не врезается в стенки.

Почему `0.5`? Собачка стоит на строку выше лабиринта, а стенка нарисована посередине строки. Поэтому к номеру строки прибавляем половину.

Функция `generateKeyframes` превращает каждую точку пути в ключевой кадр. Кадр — это объект со свойством [`transform`](/css/transform/) и значением `translate(…)`. Массив кадров передаём в метод [`animate()`](https://developer.mozilla.org/en-US/docs/Web/API/Element/animate) из Web Animations API, и между кадрами браузер плавно перемещает собачку.

## Запускаем собачку

Для запуска собачки нам нужно обновить колбэк `getBall`:

```tsx
// Maze.tsx
const getBall = useCallback(() => {
  const start = { x: 0, y: 0 } // 🐶

  const end = { x: 0, y: fieldSize + 1 } // 🎾

  const path = generatePathAroundWalls(walls, start, end)
  dogRef.current?.animate(generateKeyframes(path), {
    duration: 3000,
    easing: 'linear',
    fill: 'forwards',
  })
}, [walls])
```

Два момента, на которые стоит обратить внимание:

1. Зависимость `walls` в массиве зависимостей хука `useCallback`. Нужно обновлять функцию-колбэк при добавлении или удалении стенок.
1. Метод `animate`. Передаём в него `keyframes` и объект с настройками анимации. В настройках указываем продолжительность анимации, функцию сглаживания и что делать с элементом после анимации.

Ключевое слово `forwards` означает, что элемент останется в последнем состоянии анимации, собачка от мячика не убежит.

Попробуйте сами.

<iframe title="Демо игры с собачкой и мячиком" src="https://maze-demo.hellsquirrel.dev" height="650"></iframe>

<aside>

⚠️ Демка собрана по первой версии статьи. В ней собачка срезает углы по диагонали, а код выше ведёт её только вниз и вбок.

</aside>

## Посмотрите на лабиринт

Посмотрите на код компонента `Maze`, подумайте, что с ним не так.

```tsx
import {
  fieldSize,
  maxWallLength,
  minWallLength,
} from './constants'
import { parrotsToPixels } from './units'
import { useCallback, useState, useRef } from 'react'
import styles from './Maze.module.css'
import { Dog } from './Dog'

type Wall = {
  left: number
  width: number
}

const randomInt = (minVal: number, maxVal: number) =>
  Math.floor(Math.random() * (maxVal - minVal + 1)) + minVal

const generateNewWall = (): Wall => {
  const width = randomInt(minWallLength, maxWallLength)
  const alignLeft = Math.random() > 0.5

  return {
    left: alignLeft ? 0 : fieldSize - width,
    width,
  }
}

type Point = {
  x: number
  y: number
}
const generatePathAroundWalls = (
  walls: Wall[],
  start: Point,
  end: Point,
): Point[] => {
  const path = [start]
  let x = start.x

  walls.forEach((wall, row) => {
    if (wall.width === 0) {
      return
    }

    const y = start.y + row + 0.5
    const gapX = wall.left === 0 ? wall.width : 0

    path.push({ x, y }, { x: gapX, y })
    x = gapX
  })

  path.push({ x, y: end.y }, end)
  return path
}

const generateKeyframes = (path: Point[]) =>
  path.map(({ x, y }) => {
    const dx = parrotsToPixels(x)
    const dy = parrotsToPixels(y)

    return { transform: `translate(${dx}px, ${dy}px)` }
  })

export const Maze = () => {
  const size = parrotsToPixels(fieldSize)
  const [walls, setWalls] = useState<Wall[]>(() =>
    Array.from({ length: fieldSize }, () => ({
      left: 0,
      width: 0,
    })),
  )

  const dogRef = useRef<HTMLDivElement>(null)

  const toggleWall = useCallback((mazeRow: number) => {
    setWalls((walls) =>
      walls.map((wall, i) => {
        if (i === mazeRow) {
          if (wall.width === 0) {
            return generateNewWall()
          } else {
            return {
              left: 0,
              width: 0,
            }
          }
        }
        return wall
      }),
    )
  }, [])

  const getBall = useCallback(() => {
    const start = { x: 0, y: 0 } // 🐶

    const end = { x: 0, y: fieldSize + 1 } // 🎾

    const path = generatePathAroundWalls(walls, start, end)
    dogRef.current?.animate(generateKeyframes(path), {
      duration: 3000,
      easing: 'linear',
      fill: 'forwards',
    })
  }, [walls])

  return (
    <>
      <button onClick={getBall}>Апорт!</button>
      <Dog ref={dogRef} />
      {/* 🐶 */}
      <div
        style={{
          width: size,
          height: size,
        }}
        className={styles.maze}
      >
        {Array.from({ length: fieldSize }, (_, i) => (
          <button
            key={i}
            style={{ height: parrotsToPixels(1) }}
            className={styles.button}
            aria-label={`Стенка в строке ${i + 1}`}
            aria-pressed={walls[i].width > 0}
            onClick={() => toggleWall(i)}
          >
            <span
              className={styles.wall}
              style={{
                width: parrotsToPixels(walls[i].width),
                left: parrotsToPixels(walls[i].left),
              }}
            />
          </button>
        ))}
      </div>
    </>
  )
}
```

Несмотря на то, что собачка добегает до мячика, код компонента далёк от совершенства. Слишком много логики содержится в одном файле компонента. Создание подобных компонентов — это типичная ошибка при знакомстве с React. Проблема в том, что мы не нашли удобного способа разделить состояние между всеми компонентами и просто сложили всё в одну кучу (точнее, в один лабиринт).

Даже когда кажется, что всё работает, стоит проверить UX (user experience, пользовательский опыт). Путь собачки рассчитывается по стенкам в момент нажатия «Апорт!». Стенки, которые добавили во время бега, собачка не заметит. У неё появляется суперспособность проходить сквозь стенки.

Попробуйте доработать лабиринт самостоятельно:

1. Уберите суперспособность. Запретите строить стенки, пока идёт анимация: для этого добавьте ещё одну переменную-состояние. Другой вариант: рассчитывайте путь постепенно, учитывая только следующую стенку.
1. Выполните последнее требование: сбросить лабиринт и начать всё заново. Добавьте кнопку сброса. Она очищает `walls` и возвращает собачку на старт.

В следующей статье разберёмся, как разделить состояние между компонентами.
