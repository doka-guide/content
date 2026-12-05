---
title: "`:read-write`"
description: "Показываем возможность изменения элемента."
baseline:
  - group: read-write-pseudos
    features:
      - css.selectors.read-write
authors:
  - delioncourts
contributors:
  - drakesbot12
keywords:
  - псевдокласс
related:
  - html/textarea
  - html/input
  - css/pseudoclasses
tags:
  - doka
---
## Кратко

Псевдокласс `:read-write` применяется к элементам формы и другим узлам, которые пользователь может редактировать. Он помогает отличать редактируемые поля от тех, которые доступны только для чтения.

К таким элементам относятся, например, текстовые [`<input>`](/html/input/), [`<textarea>`](/html/textarea/) и любые элементы с атрибутом [`contenteditable`](/html/global-attrs/).

## Пример

Покажем базовое использование: выделим редактируемые поля синей рамкой, а поле только для чтения приглушим.

```html
<label>
  Редактируемое поле
  <input type="text" placeholder="Можно менять текст">
</label>
<label>
  Только для чтения
  <input type="text" value="Нельзя редактировать" readonly>
</label>
<label>
  Многострочное поле
  <textarea placeholder="Пишите сюда..."></textarea>
</label>
```

```css
input:read-write,
textarea:read-write {
  border-color: #2E9AFF;
}

input:read-only {
  opacity: 0.5;
}
```

<iframe title="Демонстрация работы :read-write" src="demos/basic/" height="480"></iframe>

## Как пишется

Псевдокласс `:read-write` выбирает элементы, которые можно редактировать:

- текстовые `<input>` без атрибутов `readonly` и [`disabled`](/html/disabled/);
- `<textarea>` без `readonly` и `disabled`;
- любые элементы с `contenteditable`.

```css
input:read-write,
textarea:read-write,
[contenteditable]:read-write {
  border: 1px solid #2E9AFF;
}
```

Поля, которые нельзя редактировать в принципе, под `:read-write` не попадают. Это, например, `<input>` с типами `checkbox`, `radio`, `range` и `button`. Они всегда считаются доступными только для чтения.

## Как понять

Браузер сам определяет, может ли пользователь изменить содержимое элемента.

Поле попадает под `:read-write`, если в него можно вводить текст и у него нет атрибутов `readonly` и `disabled`. Элемент, который не является полем формы, попадает под `:read-write`, только если у него есть атрибут `contenteditable`.

Все остальные элементы попадают под противоположный псевдокласс [`:read-only`](/css/read-only/).

## Подсказки

💡 `:read-write` пригодится, если скрипт включает и выключает редактирование полей: добавляет или убирает атрибуты `readonly`, `disabled` или `contenteditable`. Стили переключатся сами, без дополнительных классов.
