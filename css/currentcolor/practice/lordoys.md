🛠 Есть очень хороший пример использования `currentColor`. Допустим, есть кнопка с текстом и поясняющей иконкой внутри.

```html
<button>
  <span>Удалить</span>
  <svg>...</svg>
</button>
```

Мы можем применить `currentColor` для окрашивания иконки в такой же цвет, как и текст. В итоге, просто меняя свойство [`color`](/css/color/), мы стилизуем оба элемента внутри кнопки.

```css
button {
  color: #2E9AFF;
}

svg {
  fill: currentColor;
}
```

Попробуйте сами, очень легко!

<iframe title="Пример с кнопкой" src="../demos/interactive/" height="200"></iframe>
