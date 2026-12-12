Если у вас нет возможности использовать TypeScript, а типизировать код хочется, то можно использовать JavaScript с аннотациями типов в [JSDoc](https://www.typescriptlang.org/docs/handbook/jsdoc-supported-types.html).

```js
/** @type {number} */
let age

/**
 * @param {string} name
 */
function sayMyName(name) {
  console.log(`Привет, ${name}`)
}

/**
 * @returns {Date}
 */
function getCurrentDate() {
  return new Date()
}
```

Без дополнительных настроек это только документация и удобное автодополнение в IDE:

![Пример автодополнения из среды разработки VS Code](../images/vscode-autocomplete.png)

Но если добавить в начало файла комментарий `// @ts-check`, TypeScript проверит в этом файле и типы. Чтобы проверять все JS-файлы проекта, включите опцию `checkJs` в _tsconfig.json_.
