---
title: "`ruby-position`"
description: "Управляем размещением аннотаций (руби-текста) относительно основного текста: над ним, под ним, между символами или в чередующемся порядке."
baseline:
  - group: ruby-position
    features:
      - css.properties.ruby-position
      - css.properties.ruby-position.over
      - css.properties.ruby-position.under
      - css.properties.ruby-position.inter-character
authors:
  - drakesbot12
keywords:
  - фуригана
  - руби
  - аннотации
  - позиция
  - японский
related:
  - html/ruby
  - css/ruby-align
  - css/writing-mode
tags:
  - doka
---

## Кратко

Свойство `ruby-position` задаёт, с какой стороны от базового текста встанут аннотации `<rt>` в элементе [`<ruby>`](/html/ruby/). Чаще всего им переносят аннотацию под текст.

## Пример

```html
<ruby>
  山川
  <rp> (</rp>
  <rt>Горы и реки</rt>
  <rp>) </rp>
</ruby>
<ruby>
  花鳥
  <rp> (</rp>
  <rt>Цветы и птицы</rt>
  <rp>) </rp>
</ruby>
<ruby>
  日月
  <rp> (</rp>
  <rt>Солнце и луна</rt>
  <rp>) </rp>
</ruby>
```

```css
ruby {
  ruby-position: under;
}
```

<iframe title="Аннотация под базовым текстом с ruby-position: under" src="demos/basic/" height="270"></iframe>

## Как пишется

```css
ruby {
  ruby-position: over;
}
```

- `over` — аннотация над текстом. В вертикальном письме — справа от него.
- `under` — аннотация под текстом. В вертикальном письме — слева от него.
- `alternate` — по спецификации значение по умолчанию. Нужно для двух уровней аннотаций: первый встаёт над текстом, второй — под ним. `alternate under` меняет их местами.
- `inter-character` — аннотация встаёт справа от каждого символа и пишется сверху вниз. Значение нужно для фонетической азбуки, которой подписывают иероглифы на Тайване. В вертикальном письме оно работает как `over`.

Задавайте свойство элементу `<ruby>` или его родителю. На самом `<rt>` оно не сработает.

<aside>

⚠️ `alternate` пока работает только в Firefox, а `inter-character` — только в Safari. В Chrome и Safari по умолчанию работает `over`.

</aside>

## Как понять

В японском и китайском аннотации подсказывают произношение или значение иероглифов. Обычно их пишут над текстом, но в учебниках бывает и под ним.

Иногда у слова две аннотации сразу, например чтение и перевод. Их удобно делать вложенными `<ruby>`: внешнему задать `ruby-position: under`, внутреннему — `over`. Так работает во всех браузерах.

В интерактивной демке выберите значение для каждой группы иероглифов.

<iframe title="Интерактивная демка по ruby-position" src="demos/practice/" height="300"></iframe>

## Подсказки

💡 Значения `over` и `under` работают во всех браузерах с декабря 2024 года. Раньше Safari понимал только `-webkit-ruby-position`, и вместо `over` и `under` там писали `before` и `after`.

💡 Подробнее обо всех свойствах руби-аннотаций можно прочитать в [спецификации CSS Ruby Layout Module Level 1](https://drafts.csswg.org/css-ruby-1/).
