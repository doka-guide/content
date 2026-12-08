---
title: "`ruby-overhang`"
description: "Позволяем (или нет) выходить руби-подписи за пределы основного текста."
baseline:
  - group: ruby-overhang
    features:
      - css.properties.ruby-overhang
      - css.properties.ruby-overhang.auto
      - css.properties.ruby-overhang.none
authors:
  - drakesbot12
keywords:
  - руби
  - ruby
  - надписи
  - пределы
related:
  - css/ruby-align
  - css/ruby-position
  - html/ruby
tags:
  - doka
---

## Кратко

Свойство `ruby-overhang` решает, может ли аннотация `<rt>` заходить на соседний текст, если она шире базового текста в элементе [`<ruby>`](/html/ruby/).

## Пример

```html
<p>
  あいう<ruby class="auto">表<rt>おもて</rt></ruby>あいう
</p>
<p>
  あいう<ruby class="none">表<rt>おもて</rt></ruby>あいう
</p>
```

```css
.auto {
  ruby-overhang: auto;
}

.none {
  ruby-overhang: none;
}
```

<aside>

⚠️ Свойство работает в Chrome 151+ и Safari 18.2+. Firefox его пока не поддерживает.

</aside>

<iframe title="Пример работы ruby-overhang" src="demos/basic/" height="180"></iframe>

Во втором абзаце аннотация не заходит на соседние знаки, поэтому браузер раздвигает строку.

## Как пишется

```css
ruby {
  ruby-overhang: auto;
}
```

- `auto` — значение по умолчанию. Аннотация может зайти на соседний текст. Насколько, решает браузер, обычно не больше чем на половину знака аннотации.
- `spaces` — аннотация может зайти только на соседние пробелы. Если рядом другой текст, браузер раздвигает строку. Значение есть в Chrome 151+, в Safari пока только в бета-версии.
- `none` — старое название `spaces`, работает так же. Его понимают и Chrome, и Safari.

## Как понять

Если аннотация шире базового текста, блок руби растягивается. Вокруг иероглифа появляются пустые промежутки, и строка выглядит дырявой. Когда аннотации можно немного зайти на соседние знаки, промежутков меньше. Чтобы аннотация не задевала соседний текст, используйте `none`.

## Подсказки

💡 Свойство наследуется. Его можно задать элементу `<ruby>` или сразу всему абзацу.

💡 Подробнее обо всех свойствах руби-аннотаций можно прочитать в [спецификации CSS Ruby Layout Module Level 1](https://drafts.csswg.org/css-ruby-1/).
