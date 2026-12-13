---
title: "Rollup"
description: "Сборщик проектов JavaScript."
authors:
  - bellabzhu
contributors:
  - solarrust
related:
  - tools/webpack
  - tools/bundlers
tags:
  - article
keywords:
  - сборщик
  - бандл
---

## Кратко

[Rollup](https://rollupjs.org/) — это [сборщик проекта](/tools/bundlers/) для JavaScript. Его часто выбирают для библиотек: он собирает компактный код сразу в нескольких форматах.

Сборщик [Vite](https://vite.dev) долго использовал Rollup для финальной сборки проекта. С Vite 8 его заменил Rolldown — сборщик на Rust с похожим API.

## Установка

Для установки нужен [Node.js](/tools/nodejs/) 18 или новее, но лучше взять актуальную LTS-версию. Обычно Rollup ставят в сам проект через [npm](/tools/package-managers/):

```bash
npm install --save-dev rollup
```

Тогда у каждого проекта своя версия сборщика, а запускают его через `npx rollup`. Можно поставить Rollup и глобально, командой `npm install --global rollup`. Команда `rollup` будет доступна из любой папки.

## Как пользоваться

Обычно Rollup используют из [командной строки](/tools/cli/), но у него есть ещё и [JavaScript API](https://rollupjs.org/javascript-api/).

Посмотреть список команд можно так:

```bash
npx rollup --help
```

А эта команда собирает бандл, то есть итоговый файл _bundle.js_. Сборка начинается с входной точки _main.js_:

```bash
npx rollup main.js --file bundle.js --format iife
```

Формат `iife` _(Immediately Invoked Function Expression)_ заворачивает код в функцию, которая сразу же запускается. Такой файл подключают на страницу через [`<script>`](/html/script/).

## Как настроить

Настройки сборки пишут в файле _rollup.config.mjs_ в корне проекта:

```js
export default {
  input: 'src/main.js',
  output: {
    file: 'bundle.js',
    format: 'es'
  }
}
```

Расширение _.mjs_ говорит Node.js, что в файле [ES-модуль](/js/modules/) с `export`. Если в _package.json_ указано `"type": "module"`, файл можно назвать _rollup.config.js_.

Запустим сборку. Флаг `-c` (`--config`) говорит Rollup взять настройки из файла:

```bash
npx rollup -c
```

Сам Rollup находит только файлы по относительным путям вроде `./utils.js`. Импорт пакета из npm, например `import { nanoid } from 'nanoid'`, он оставит в итоговом файле как есть. Браузер такой импорт не выполнит.

Чтобы пакеты попали в бандл, подключают плагины:

- [_@rollup/plugin-node-resolve_](https://www.npmjs.com/package/@rollup/plugin-node-resolve) находит пакеты в _node_modules_;
- [_@rollup/plugin-commonjs_](https://www.npmjs.com/package/@rollup/plugin-commonjs) переводит пакеты из формата CommonJS с `require()` в ES-модули.

Плагины ставят в проект так же, как сам Rollup:

```bash
npm install --save-dev \
  @rollup/plugin-node-resolve @rollup/plugin-commonjs
```

И добавляют в настройки:

```js
import { nodeResolve } from '@rollup/plugin-node-resolve'
import commonjs from '@rollup/plugin-commonjs'

export default {
  input: 'src/main.js',
  output: {
    file: 'bundle.js',
    format: 'es'
  },
  plugins: [nodeResolve(), commonjs()]
}
```

С плагином [_@web/rollup-plugin-html_](https://www.npmjs.com/package/@web/rollup-plugin-html) входной точкой может быть не только файл _.js_, но и _.html_.

## Что умеет

- пересобирает бандл при изменении кода в режиме наблюдения: `npx rollup -c --watch`;
- останавливает сборку на синтаксической ошибке и показывает файл и строку;
- может сделать из одного проекта несколько бандлов в разных форматах: ES-модули, CommonJS для Node.js, IIFE для подключения через `<script>`;
- поддерживает плагины: например, с [_@rollup/plugin-terser_](https://www.npmjs.com/package/@rollup/plugin-terser) сжимает код, убирает пробелы и укорачивает имена переменных;
- использует tree shaking;
- использует разделение кода _(code splitting)_.

### Tree shaking

[Tree shaking](https://en.wikipedia.org/wiki/Tree_shaking) — это метод оптимизации: сборщик находит неиспользуемый код и убирает его из бандла. Так приложение весит меньше и быстрее загружается. В большом проекте такой код вручную не найти.

Лучше всего tree shaking работает с ES-модулями. По `import` и `export` сборщик видит, какой код на самом деле используется. Например, в модуле две функции, а импортируют одну:

```js
// utils.js
export function sum(a, b) {
  return a + b
}

export function multiply(a, b) {
  return a * b
}

// main.js
import { sum } from './utils.js'

console.log(sum(2, 3))
```

В бандл попадёт только `sum`.

Код с побочными эффектами сборщик оставляет, даже если его экспорты нигде не используются. Побочный эффект — то, что видно за пределами модуля:

- изменение глобального объекта или [DOM](/js/dom/);
- вывод в консоль;
- вызов функции, про которую сборщик не может доказать, что она ничего не меняет.

В Rollup tree shaking включён по умолчанию. Его можно выключить опцией `treeshake: false`. В [Webpack](/tools/webpack/) 5 tree shaking по умолчанию работает в режиме `production`. Сам Webpack неиспользуемые экспорты только помечает. Удаляет их Terser, когда сжимает код.

### Разделение кода _(code splitting)_

Когда сборщик собирает большой проект в один файл, браузер долго его загружает. Поэтому Rollup умеет [разделять код](https://developer.mozilla.org/en-US/docs/Glossary/Code_splitting). Модули, которые подключают через динамический `import()`, он выносит в отдельные файлы:

```js
const button = document.querySelector('.chart-button')

button.addEventListener('click', async () => {
  const { openChart } = await import('./chart.js')
  openChart()
})
```

Код _chart.js_ попадёт в отдельный файл бандла. Браузер загрузит его только после клика. Это [ленивая загрузка](https://developer.mozilla.org/en-US/docs/Web/Performance/Guides/Lazy_loading) _(lazy load)_.

Если тот же модуль подключают ещё и обычным `import`, отдельного файла не будет: Rollup оставит модуль в основном файле.

Если входных точек несколько, их общий код Rollup тоже выносит в отдельный файл. Так код не дублируется, а браузер кеширует общий файл один раз.

Разделение работает в форматах `es`, `cjs`, `amd` и `system`. Форматы `iife` и `umd` его не поддерживают. А вместо `output.file` в настройках указывают `output.dir` с папкой для файлов:

```js
export default {
  input: ['src/main.js', 'src/admin.js'],
  output: {
    dir: 'dist',
    format: 'es'
  }
}
```
