🛠 Поскольку `:root` — это псевдокласс, его [специфичность](/css/specificity/) будет выше, чем селекторов по тегу `html` или `svg`.

В примере ниже фон документа окрасится в голубой цвет, а не в розовый.

```css
:root {
  background-color: #2E9AFF;
}

html {
  background-color: #F498AD;
}
```

<iframe title="Псевдокласс :root — Дока" src="../demos/root/" height="250"></iframe>
