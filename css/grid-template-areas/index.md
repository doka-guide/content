---
title: "`grid-template-areas`"
description: "Прописываем где какие области грида будут находиться."
baseline:
  - group: grid
    features:
      - css.properties.grid-template-areas
authors:
  - solarrust
editors:
  - tachisis
keywords:
  - имена областей
  - грид-область
related:
  - css/grid-area
  - css/grid-guide
  - tools/markdown
tags:
  - doka
---

## Кратко

Позволяет задать шаблон сетки расположения элементов внутри грид-контейнера. Свойство `grid-template-areas` создаёт именованные грид-области и указывает, где они располагаются. А свойство [`grid-area`](/css/grid-area/) помещает элемент в нужную область по её имени.

## Пример

```css
.container {
  display: grid;
  grid-template-columns: 1fr 200px 1fr;
  grid-template-rows: repeat(4, 150px);
  grid-template-areas:
    "header header header"
    "content content 👾"
    "content content ."
    "footer footer footer";
}
```

## Как пишется

- `none` (значение по умолчанию) — области сетки не задано имя.
- `.` — означает пустую ячейку.
- **имя области** — собственно название области, может быть абсолютно любым словом или даже эмодзи! 🤯

Обратите внимание, что нужно называть каждую из ячеек. Например, если шапка или подвал нашего сайта будут занимать все три существующие колонки, то названия этих областей нужно будет написать трижды. Удобнее всего будет подписывать области в виде некой таблицы. Подобный способ записи чем-то похож на [таблицы в Markdown](/tools/markdown/#tablicy):

```css
.container {
  display: grid;
  grid-template-columns: repeat(3, 500px);
  grid-template-rows: repeat(4, 1fr);
  grid-template-areas:
    "header header header"
    "content content 👾"
    "content content ."
    "footer footer footer";
}

.item1 {
  grid-area: header;
}

.item2 {
  grid-area: content;
}

.item3 {
  grid-area: 👾;
}

.item4 {
  grid-area: footer;
}
```

Обратите внимание, что между строками не ставят запятые или какие-то другие символы, а имена разделяют пробелами.

Получится такая раскладка:

![Пример реализации свойства grid-template-areas.](images/1.png)

## Подсказки

💡 Имена областей должны разделяться пробелами. Это важно, особенно если вы хотите расположить рядом две пустые ячейки. Разделите точки пробелами, иначе браузер подумает, что это одна пустая ячейка.

<aside>

📝 Полный список свойств гридов можно посмотреть в [гайде по grid](/css/grid-guide/).

</aside>
